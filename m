From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] battleships: init at 2.15
Date: Mon, 27 Jul 2026 15:57:19 +0000
Message-ID: <533855.c5093625299@nixpkgs.nixlore.dev>
In-Reply-To: <533855@nixpkgs.nixlore.dev>
References: <533855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533855#issuecomment-5093625299
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debugged this with Claude; the [`name` array](https://gitlab.com/esr/bs/-/blob/2.15/bs.c#L86) uses `LOGIN_NAME_MAX`, which is [256 on Linux](https://github.com/bminor/glibc/blob/glibc-2.42/sysdeps/unix/sysv/linux/bits/local_lim.h#L90) but isn't defined on macOS.

Expand this for an `npb` report with a concrete patch that fixes the macOS build.
## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · d75fa859c45eff1c2f9b59c72ef84d4dd465fb5e → c7e7d44f555793bc8d169a0c060ebccf64b7581b\*

Expand this for a reproducible command.
```sh
npb --base d75fa859c45eff1c2f9b59c72ef84d4dd465fb5e --head c7e7d44f555793bc8d169a0c060ebccf64b7581b --patch /dev/stdin -s x86_64-linux -s aarch64-linux -s aarch64-darwin <<'PATCH'
diff --git a/pkgs/by-name/ba/battleships/login-name-max.patch b/pkgs/by-name/ba/battleships/login-name-max.patch
new file mode 100644
index 000000000000..6f9694872dfc
--- /dev/null
+++ b/pkgs/by-name/ba/battleships/login-name-max.patch
@@ -0,0 +1,24 @@
+diff --git a/bs.c b/bs.c
+index fb938df..856f6b3 100644
+--- a/bs.c
++++ b/bs.c
+@@ -18,6 +18,19 @@
+ #include <time.h>
+ #include <unistd.h>
+ 
++/*
++ * LOGIN_NAME_MAX is a POSIX limit that glibc defines in <limits.h>, but not
++ * every platform does: macOS exposes only the POSIX floor
++ * _POSIX_LOGIN_NAME_MAX (9) there and reports the real limit at runtime via
++ * sysconf(_SC_LOGIN_NAME_MAX), which returns MAXLOGNAME from <sys/param.h>.
++ * The name buffer below is a static array and so needs a compile-time bound;
++ * MAXLOGNAME is that same value, so use it where LOGIN_NAME_MAX is missing.
++ */
++#ifndef LOGIN_NAME_MAX
++#include <sys/param.h>
++#define LOGIN_NAME_MAX MAXLOGNAME
++#endif
++
+ static int getcoord(int);
+ 
+ /*
diff --git a/pkgs/by-name/ba/battleships/package.nix b/pkgs/by-name/ba/battleships/package.nix
index ae2fe61d8fe7..b8eb408123d5 100644
--- a/pkgs/by-name/ba/battleships/package.nix
+++ b/pkgs/by-name/ba/battleships/package.nix
@@ -36,6 +36,13 @@ stdenv.mkDerivation (finalAttrs: {
     "bs.6"
   ];
 
+  patches = [
+    # bs.c sizes its login-name buffer with LOGIN_NAME_MAX, which glibc defines
+    # in <limits.h> but Darwin does not. Fall back to MAXLOGNAME there, which is
+    # the value macOS itself reports for sysconf(_SC_LOGIN_NAME_MAX).
+    ./login-name-max.patch
+  ];
+
   # Upstream bs.c has two declaration mismatches that newer GCC treats
   # as errors
   postPatch = ''
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `battleships`

### `aarch64-linux`

➖ → ✅ · 1 package
- `battleships`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `battleships`
