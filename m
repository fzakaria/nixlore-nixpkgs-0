From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: support WASI
Date: Mon, 26 Oct 2026 10:27:57 +0000
Message-ID: <579168.patch.c4a14003f3a3@nixpkgs.nixlore.dev>
In-Reply-To: <579168@nixpkgs.nixlore.dev>
References: <579168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579168/commits/c4a14003f3a37ab3ad7e7d3b0ea7928792e89afe
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the `linux-generic32` target on WASI, and disable the features that need APIs that WASI does not have: assembly, threads, sockets, `dlopen`, `mmap` and terminal control.
Build only the libraries (`no-apps`), because the `openssl` executable needs `alarm` and `fork`.
Link `libwasi-emulated-getpid`, because `libcrypto` calls `getpid`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 .../development/libraries/openssl/default.nix | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index e2a921322408..efd03bf2e867 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -39,7 +39,9 @@
 assert (securityLevel == null) || (securityLevel >= 0 && securityLevel <= 5);
 
 let
-  useBinaryWrapper = !(stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin);
+  # On WASI, there is no `openssl` executable to wrap (see `no-apps`).
+  useBinaryWrapper =
+    !(stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin || stdenv.hostPlatform.isWasi);
 
   common =
     {
@@ -173,6 +175,8 @@ let
             "./Configure ios${toString stdenv.hostPlatform.parsed.cpu.bits}-cross"
           else if stdenv.hostPlatform.isCygwin then
             "./Configure Cygwin-${stdenv.hostPlatform.linuxArch}"
+          else if stdenv.hostPlatform.isWasi then
+            "./Configure linux-generic${toString stdenv.hostPlatform.parsed.cpu.bits}"
           else
             throw "Not sure what configuration to use for ${stdenv.hostPlatform.config}"
         );
@@ -228,6 +232,21 @@ let
       # intent was that this would be configured properly automatically,
       # but that doesn't appear to be the case.
       ++ lib.optional stdenv.hostPlatform.isOpenBSD "no-devcryptoeng"
+      # WASI has no assembly, threads, sockets, `dlopen`, `mmap` or terminal control.
+      # The `openssl` executable needs `alarm` and `fork`, which WASI does not have.
+      ++ lib.optionals stdenv.hostPlatform.isWasi [
+        "no-afalgeng"
+        "no-apps"
+        "no-asm"
+        "no-devcryptoeng"
+        "no-dso"
+        "no-secure-memory"
+        "no-sock"
+        "no-threads"
+        "no-ui-console"
+        "-D_WASI_EMULATED_GETPID"
+        "-lwasi-emulated-getpid"
+      ]
       ++ lib.optionals (stdenv.hostPlatform.isMips && stdenv.hostPlatform ? gcc.arch) [
         # This is necessary in order to avoid openssl adding -march
         # flags which ultimately conflict with those added by
