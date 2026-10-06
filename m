From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuv: skip sizeof test on musl
Date: Tue, 06 Oct 2026 16:07:48 +0000
Message-ID: <570930.patch.1779277ac7b9@nixpkgs.nixlore.dev>
In-Reply-To: <570930@nixpkgs.nixlore.dev>
References: <570930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570930/commits/1779277ac7b9271c949f8a59daf6beae43cb370c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libuv 1.53.0 added test/test-sizeof.c (libuv/libuv#5139), which asserts
hard-coded sizes for every public struct. The table for __linux__ is
keyed only on architecture and was recorded against glibc, so it fails
on musl:

    Assertion failed in test/test-sizeof.c on line 871:
    `sizeof(uv_getnameinfo_t) == (1320)` (544 == 1320)

uv_getnameinfo_t embeds `char host[NI_MAXHOST]` and
`char service[NI_MAXSERV]` (include/uv/unix.h). glibc's netdb.h defines
NI_MAXHOST as 1025, while musl's defines it as 255 (NI_MAXSERV is 32 in
both). That is 770 fewer bytes, or 776 after padding the struct to
8-byte alignment, giving 544 instead of 1320 on x86_64. On x86_64 every
other checked size matches glibc. On aarch64-musl the test was observed
to abort earlier, on uv_loop_t:

    Assertion failed in test/test-sizeof.c on line 842:
    `sizeof(uv_loop_t) == (856)` (848 == 856)

This is because musl's pthread_mutex_t is 40 bytes on 64-bit targets,
while the aarch64 table expects glibc's 48. This was checked by running
the cross-compiled test runner under qemu-user, where the same test
passes for aarch64-unknown-linux-gnu. So fixing only the getnameinfo
number would not be enough.

Skipping the test hides nothing it could catch, but the getnameinfo
difference does point at a real upstream problem. musl's netdb.h only
defines NI_MAXHOST when _GNU_SOURCE or _BSD_SOURCE is in effect, and
uv/unix.h falls back to 1025 otherwise. libuv itself is built with
musl's default feature macros (255), but a consumer compiled with, for
example, -D_POSIX_C_SOURCE=200809L sees a 1320-byte uv_getnameinfo_t
with req->service and req->retcode at other offsets, and reads garbage
from them after a synchronous uv_getnameinfo(). Building everything
from source does not avoid this, and glibc is unaffected because its
NI_MAXHOST matches the fallback. The sizeof test is compiled with
libuv's own flags, so it cannot detect this on any libc.

Nobody has reported or fixed either issue upstream yet, so skip the
test on musl the same way the other platform-specific failures are
skipped.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libuv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index 2387663eee29..d35e64ead13e 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -133,6 +133,13 @@ stdenv.mkDerivation (finalAttrs: {
         # Aborts (SIGABRT, exit 134)
         "poll_nested_epoll"
       ]
+      ++ lib.optionals stdenv.hostPlatform.isMusl [
+        # The expected struct sizes for Linux are recorded against glibc.
+        # uv_getnameinfo_t embeds char host[NI_MAXHOST], which is 1025 on
+        # glibc but 255 on musl, and musl's pthread types differ in size
+        # from glibc's on some architectures (e.g. aarch64).
+        "sizeof"
+      ]
       ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
         # ENETUNREACH when performed in jailed build env
         "tcp_connect"
