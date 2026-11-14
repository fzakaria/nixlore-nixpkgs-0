From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teleport: fix rdpclient linking with Go 1.26.11
Date: Sat, 14 Nov 2026 21:11:31 +0000
Message-ID: <588350.patch.1851bfa3c3a1@nixpkgs.nixlore.dev>
In-Reply-To: <588350@nixpkgs.nixlore.dev>
References: <588350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588350/commits/1851bfa3c3a1c7a729c22b96ffd7727e520e5b38
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go 1.26.11 tightened cgo linker flag validation:

- -l flags may no longer contain ':', so -l:librdp_client.a is
  rejected on Linux.
- Libraries in -L directories within the source tree are now scanned
  and rejected if they contain LTO bitcode, which the Rust staticlib
  does (__LLVM,__bitcode on Darwin, .llvmbc on Linux).

Reference rdpClient by its store path instead of symlinking it into
the source tree; cmd/go does not scan paths outside the build tree.
Since rdpClient only provides a static library, plain -lrdp_client
links it statically on both platforms.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/build-support/teleport/default.nix     | 12 ++++++------
 pkgs/build-support/teleport/rdpclient.patch | 10 +++++-----
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/teleport/default.nix b/pkgs/build-support/teleport/default.nix
index 22a686eb92f8..317f3b6615cf 100644
--- a/pkgs/build-support/teleport/default.nix
+++ b/pkgs/build-support/teleport/default.nix
@@ -13,6 +13,7 @@
   pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
+  replaceVars,
   rustc,
   stdenv,
   xdg-utils,
@@ -159,8 +160,11 @@ buildGoModule (finalAttrs: {
 
   patches =
     extPatches
-    ++ [
-      ./rdpclient.patch
+    # Refer to rdpClient by its store path rather than linking it into the source
+    # tree. Since Go 1.26.11, cmd/go rejects libraries in source-tree -L
+    # directories that contain LTO bitcode, which the Rust staticlib does.
+    ++ lib.optionals withRdpClient [
+      (replaceVars ./rdpclient.patch { inherit rdpClient; })
     ]
     ++ lib.optionals (lib.versionOlder version "18.8.0") [
       ./0001-fix-add-nix-path-to-exec-env.patch
@@ -177,10 +181,6 @@ buildGoModule (finalAttrs: {
 
   preBuild = ''
     cp -r ${webassets} webassets
-  ''
-  + lib.optionalString withRdpClient ''
-    ln -s ${rdpClient}/lib/* lib/
-    ln -s ${rdpClient}/include/* lib/srv/desktop/rdp/rdpclient/
   '';
 
   # Multiple tests fail in the build sandbox
diff --git a/pkgs/build-support/teleport/rdpclient.patch b/pkgs/build-support/teleport/rdpclient.patch
index ad97288acec5..ee88d712d656 100644
--- a/pkgs/build-support/teleport/rdpclient.patch
+++ b/pkgs/build-support/teleport/rdpclient.patch
@@ -1,8 +1,8 @@
 diff --git a/lib/srv/desktop/rdp/rdpclient/client.go b/lib/srv/desktop/rdp/rdpclient/client.go
-index 4357d7aa1..7e21a0076 100644
+index bc59432..1001954 100644
 --- a/lib/srv/desktop/rdp/rdpclient/client.go
 +++ b/lib/srv/desktop/rdp/rdpclient/client.go
-@@ -52,14 +52,9 @@ package rdpclient
+@@ -57,14 +57,9 @@ package rdpclient
  
  /*
  // Flags to include the static Rust library.
@@ -14,9 +14,9 @@ index 4357d7aa1..7e21a0076 100644
 -#cgo darwin,amd64 LDFLAGS: -L${SRCDIR}/../../../../../target/x86_64-apple-darwin/release
 -#cgo darwin,arm64 LDFLAGS: -L${SRCDIR}/../../../../../target/aarch64-apple-darwin/release
 -#cgo darwin LDFLAGS: -framework CoreFoundation -framework Security -lrdp_client -lpthread -ldl -lm
-+#cgo LDFLAGS: -L${SRCDIR}/../../../../../lib -lpthread -ldl -lm -lssl -lcrypto
-+#cgo linux LDFLAGS: -l:librdp_client.a
-+#cgo darwin LDFLAGS: -framework CoreFoundation -framework Security -lrdp_client
++#cgo CFLAGS: -I@rdpClient@/include
++#cgo LDFLAGS: -L@rdpClient@/lib -lrdp_client -lpthread -ldl -lm -lssl -lcrypto
++#cgo darwin LDFLAGS: -framework CoreFoundation -framework Security
  #include <librdpclient.h>
  */
  import "C"
