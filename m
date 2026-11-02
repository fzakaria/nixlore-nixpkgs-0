From: "spotdemo4" <spotdemo4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gcc-unwrapped: enable static-pie by default for static builds
Date: Mon, 02 Nov 2026 10:19:55 +0000
Message-ID: <515233.c6574685022@nixpkgs.nixlore.dev>
In-Reply-To: <515233@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233#issuecomment-6574685022
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up: on musl, this turns static links that use `-Wl,--export-dynamic` into crashing binaries.

musl's static PIE startup (`rcrt1.o`) only applies relative relocations. When a static PIE exports its symbols, thread-local variables used from another file get `R_X86_64_TPOFF64` relocations. Nothing applies them, so those variables end up on top of musl's thread descriptor. glibc applies them, so only musl breaks. `-rdynamic` doesn't trigger it, because gcc drops it for static links; only the explicit linker flag does (`-Wl,--export-dynamic`, `-Wl,-E`, `-Xlinker -export-dynamic`).

I hit this with static duckdb, whose `unittest` is linked with CMake `ENABLE_EXPORTS`. Its bundled jemalloc writes over the main thread's descriptor, and the test crashes in `pthread_create`. Minimal reproducer with `pkgsStatic` gcc and this PR applied:
```sh
echo '__thread long counter;' > counter.c
cat > main.c <<'EOF'
#include <pthread.h>
extern __thread long counter;
static void *run(void *arg) { return arg; }
int main(void) { pthread_t t; counter = 1; pthread_create(&t, 0, run, 0); return pthread_join(t, 0); }
EOF
$CC -c counter.c main.c
$CC -static -Wl,--export-dynamic counter.o main.o -o t && ./t   # segfaults
```
To fix it in trevpkgs, I made the spec add `-Wl,--no-export-dynamic` on musl whenever it rewrites to `-static-pie`, and for an explicit `-static-pie`. Because it comes after the user's flags, it overrides them. Exported symbols are useless in a musl static binary anyway. The change is spotdemo4/trevpkgs#1285:
```
%{!r:%{!shared:%{!no-pie:%{static:%<static -static-pie -Wl,--no-export-dynamic}}}} %{static-pie:-Wl,--no-export-dynamic}
```
I worked through this with Claude Code, then reviewed it and confirmed the reproducer and the fix.

Assisted-by: Claude Code (claude-opus-5-5)
