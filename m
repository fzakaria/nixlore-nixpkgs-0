From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] canokey-qemu: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:26:14 +0000
Message-ID: <592270.patch.81196f036e8a@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/81196f036e8a32e68f43179aa66543ce806d8c93
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canokey-qemu/package.nix | 66 ++++++++++++------------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ca/canokey-qemu/package.nix b/pkgs/by-name/ca/canokey-qemu/package.nix
index fb6facbc49ae..59aaa99d984c 100644
--- a/pkgs/by-name/ca/canokey-qemu/package.nix
+++ b/pkgs/by-name/ca/canokey-qemu/package.nix
@@ -28,39 +28,37 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "add_library(canokey-qemu SHARED" "add_library(canokey-qemu STATIC"
   '');
 
-  preConfigure = ''
-    cmakeFlagsArray+=(
-      -DCMAKE_C_FLAGS=${
-        lib.escapeShellArg (
-          [
-            "-Wno-error=unused-but-set-parameter"
-            "-Wno-error=unused-but-set-variable"
-          ]
-          ++ lib.optionals stdenv.cc.isClang [
-            "-Wno-error=documentation"
-          ]
-          ++ lib.optionals stdenv.cc.isGNU [
-            # canokey-qemu contains a vendored copy of mbedtls, and
-            # mbedtls widely uses a pattern of starting unions with an
-            # unsigned int dummy member, and then initializing those unions to
-            # { 0 }.  The problem with this is that it only initializes that
-            # first union member, so in the common case where the non-dummy
-            # members are larger than the dummy member, they will only be
-            # partially initialized since GCC 15[1].  Upstream has added
-            # ad-hoc memset calls to mitigate this issue, but initializers are
-            # also still widely used.  To avoid the risk of using
-            # uninitialized memory, force the compiler to zero all bits of
-            # unions, not just the first element, until upstream has a
-            # systemic fix in place[2].
-            #
-            # [1]: https://gcc.gnu.org/gcc-15/changes.html
-            # [2]: https://github.com/Mbed-TLS/mbedtls/issues/9885
-            "-fzero-init-padding-bits=unions"
-          ]
-        )
-      }
-    )
-  '';
+  cmakeFlags = [
+    "-DCMAKE_C_FLAGS=${
+      lib.escapeShellArg (
+        [
+          "-Wno-error=unused-but-set-parameter"
+          "-Wno-error=unused-but-set-variable"
+        ]
+        ++ lib.optionals stdenv.cc.isClang [
+          "-Wno-error=documentation"
+        ]
+        ++ lib.optionals stdenv.cc.isGNU [
+          # canokey-qemu contains a vendored copy of mbedtls, and
+          # mbedtls widely uses a pattern of starting unions with an
+          # unsigned int dummy member, and then initializing those unions to
+          # { 0 }.  The problem with this is that it only initializes that
+          # first union member, so in the common case where the non-dummy
+          # members are larger than the dummy member, they will only be
+          # partially initialized since GCC 15[1].  Upstream has added
+          # ad-hoc memset calls to mitigate this issue, but initializers are
+          # also still widely used.  To avoid the risk of using
+          # uninitialized memory, force the compiler to zero all bits of
+          # unions, not just the first element, until upstream has a
+          # systemic fix in place[2].
+          #
+          # [1]: https://gcc.gnu.org/gcc-15/changes.html
+          # [2]: https://github.com/Mbed-TLS/mbedtls/issues/9885
+          "-fzero-init-padding-bits=unions"
+        ]
+      )
+    }"
+  ];
 
   outputs = [
     "out"
@@ -75,6 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/canokeys/canokey-qemu";
     description = "CanoKey QEMU Virtual Card";
