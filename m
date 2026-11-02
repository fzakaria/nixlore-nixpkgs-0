From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-pages: 0.9.1 -> 0.10.2
Date: Mon, 02 Nov 2026 12:32:50 +0000
Message-ID: <582216.patch.585393699a71@nixpkgs.nixlore.dev>
In-Reply-To: <582216@nixpkgs.nixlore.dev>
References: <582216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582216/commits/585393699a71a8695f46c37a6db1c1f624e01b0d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use fetchgit as fetchFromCodeberg timeout
- caddy -> proxy changed from 0.10.0 release
- disallow running passthru.tests on darwin

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/git-pages.nix             |  2 +-
 pkgs/by-name/gi/git-pages/package.nix | 30 ++++++++++-----------------
 2 files changed, 12 insertions(+), 20 deletions(-)

diff --git a/nixos/tests/git-pages.nix b/nixos/tests/git-pages.nix
index c7e19b7cf846..a7707dfbe215 100644
--- a/nixos/tests/git-pages.nix
+++ b/nixos/tests/git-pages.nix
@@ -10,7 +10,7 @@
       git-pages = {
         settings.server = {
           pages = "tcp/:3000";
-          caddy = "tcp/:3001";
+          proxy = "tcp/:3001";
           metrics = "tcp/:3002";
         };
       };
diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
index d51fd4513585..b249b63d0c1c 100644
--- a/pkgs/by-name/gi/git-pages/package.nix
+++ b/pkgs/by-name/gi/git-pages/package.nix
@@ -1,8 +1,8 @@
 {
   lib,
+  stdenv,
   buildGoModule,
-  fetchFromCodeberg,
-  fetchpatch,
+  fetchgit,
   nix-update-script,
   versionCheckHook,
   formats,
@@ -12,29 +12,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-pages";
-  version = "0.9.1";
+  version = "0.10.2";
   __structuredAttrs = true;
 
-  src = fetchFromCodeberg {
-    owner = "git-pages";
-    repo = "git-pages";
+  # fetchFromCodeberg tries to download tar.gz from codeberg and times out frequently
+  src = fetchgit {
+    url = "https://codeberg.org/git-pages/git-pages.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4yQ3RRJbOfMaqjJJ6CRRN7TuaYY8ScLXxMZPd4tWPwk=";
+    hash = "sha256-01X3Dc77Ge5njLIn8l24mq6MW3vp0P8SMo17R1P1g2E=";
   };
 
-  patches = [
-    # bugfix to avoid creating parent directory on start
-    # remove when https://codeberg.org/git-pages/git-pages/pulls/258 is available in the release
-    (fetchpatch {
-      name = "mkdirall-parent-dir-create.patch";
-      url = "https://codeberg.org/git-pages/git-pages/commit/507e57edbcfc0ec933a877bf26b1756ca0a61870.patch";
-      hash = "sha256-1CjU4yGmDOmYsxo3U44Cg2xLJkrmUOX5ZXTycdLs6OE=";
-    })
-  ];
-
   subPackages = [ "." ];
 
-  vendorHash = "sha256-NNIkzgRki2rtCVUnnhT44rEBcMZYiJPmsXySpxiHYR0=";
+  vendorHash = "sha256-VlagZykL6DhOXe55y98iweNk3VShzzhdXonHdQAETb8=";
 
   ldflags = [
     "-s"
@@ -46,7 +36,9 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "-version";
 
   passthru = {
-    tests = { inherit (nixosTests) git-pages-modular; };
+    tests = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+      inherit (nixosTests) git-pages-modular;
+    };
     updateScript = nix-update-script { };
     services.default = {
       imports = [
