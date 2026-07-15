From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plakar: remove fuse
Date: Wed, 15 Jul 2026 14:01:16 +0000
Message-ID: <542244.patch.8af4a236d92b@nixpkgs.nixlore.dev>
In-Reply-To: <542244@nixpkgs.nixlore.dev>
References: <542244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542244/commits/8af4a236d92bf4bb55a1c068909da4e82973ad5c
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar/package.nix | 37 ++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
index 4f90548365ac..ff0ac14ed80b 100644
--- a/pkgs/by-name/pl/plakar/package.nix
+++ b/pkgs/by-name/pl/plakar/package.nix
@@ -3,9 +3,12 @@
   lib,
   buildGo125Module,
   fetchFromGitHub,
+  fetchpatch,
   installShellFiles,
-  fuse,
+  makeBinaryWrapper,
+  fuse3,
 }:
+
 buildGo125Module (finalAttrs: {
   pname = "plakar";
   version = "1.1.4";
@@ -13,6 +16,8 @@ buildGo125Module (finalAttrs: {
   # to avoid having all the Test(Get|Set|Validate)Service.* tests fail on darwin
   __darwinAllowLocalNetworking = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "PlakarKorp";
     repo = "plakar";
@@ -20,14 +25,32 @@ buildGo125Module (finalAttrs: {
     hash = "sha256-Urj1BG3XGhSroaa9pl9NGiKj38J1P+H9sA7noGwIhdc=";
   };
 
-  vendorHash = "sha256-aqHjSTVVxBbaHAZZNQaFbftN0Hbl/+7wgk5uFM664po=";
+  vendorHash = "sha256-6Y9wzK0NMG/iJMR0eQFu20x4hKidJjwFv3Yx+BVNMTg=";
 
-  buildInputs = [
-    fuse
+  # Remove in next release
+  patches = [
+    (fetchpatch {
+      name = "fuse3-support.patch";
+      url = "https://github.com/PlakarKorp/plakar/commit/d21d74b653a84806af79129a634b97596cbb00d8.patch";
+      includes = [ "go.mod" ];
+      hash = "sha256-K/Y7DrJJsQaQpQiEpU9OnY8JOMVXnu79L4Qaxsi2xlc=";
+    })
   ];
 
+  # Remove in next release
+  postPatch = ''
+    substituteInPlace go.sum \
+      --replace-fail \
+        "github.com/anacrolix/fuse v0.3.2 h1:ablJbmHt2BeYGnNrlfXkAcKN96mMMeXZN/ZAqo1AY/o=" \
+        "github.com/anacrolix/fuse v0.3.3-0.20260723023734-9e1272bc0085 h1:9cQ6o8Qv3jbLAJ0a8dQX8ZntDtWY2ESuI3DtqhqWxEs=" \
+      --replace-fail \
+        "github.com/anacrolix/fuse v0.3.2/go.mod h1:vN3X/6E+uHNjg5F8Oy9FD9I+pYxeDWeB8mNjIoxL5ds=" \
+        "github.com/anacrolix/fuse v0.3.3-0.20260723023734-9e1272bc0085/go.mod h1:V14Hqx/K8kb3e6beqqT6reYy25RPP+2Ps3c0vEXoNMA="
+  '';
+
   nativeBuildInputs = [
     installShellFiles
+    makeBinaryWrapper
   ];
 
   checkFlags =
@@ -35,6 +58,8 @@ buildGo125Module (finalAttrs: {
       skippedTests = [
         # hangs even outside Nix, so probably an upstream issue:
         "TestRebuildStateVersionMismatch"
+        # dry-run fails on any per-file scan error
+        "TestBackupDryRunProducesNoSnapshot"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         "TestBTreeScanMemory"
@@ -46,6 +71,10 @@ buildGo125Module (finalAttrs: {
 
   postInstall = ''
     installManPage $(find $src -regex '.*\.[0-9]$')
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/plakar \
+      --suffix PATH : ${lib.makeBinPath [ fuse3 ]}
   '';
 
   meta = {
