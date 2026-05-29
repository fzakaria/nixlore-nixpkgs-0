From: "Adam Rizkalla" <ajarizzo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] zenoh: 1.4.0 -> 1.9.0
Date: Fri, 29 May 2026 07:11:59 +0000
Message-ID: <525450.patch.d1c303d6dfbb@nixpkgs.nixlore.dev>
In-Reply-To: <525450@nixpkgs.nixlore.dev>
References: <525450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525450/commits/d1c303d6dfbbaaa059045130bbed179bc8d9cb01
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Adam Rizkalla <ajarizzo@gmail.com>
---
 pkgs/by-name/ze/zenoh/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh/package.nix b/pkgs/by-name/ze/zenoh/package.nix
index 9a4aee622eeb..32340c14f2c5 100644
--- a/pkgs/by-name/ze/zenoh/package.nix
+++ b/pkgs/by-name/ze/zenoh/package.nix
@@ -8,22 +8,22 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zenoh";
-  version = "1.4.0"; # nixpkgs-update: no auto update
+  version = "1.9.0"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh";
     rev = finalAttrs.version;
-    hash = "sha256-XibcNrT9R8gdOnf4BtOi5Jqu+4XjeWngA3i/MXnkfn8=";
+    hash = "sha256-sFHUphFu5a+buSa3GQvSmGo8SFtn3V5ZqTOnWMPlvs8=";
   };
 
-  cargoHash = "sha256-z0hSjcmVOefSiPgk6ige4wsR+LikNIjwi0On1/hyi78=";
+  cargoHash = "sha256-1PjtZ5/bAnLlMbkcKAA6DCKDafItGiATjct5Pv8muas=";
 
   cargoBuildFlags = [
     "--workspace"
-    # exclude examples
-    "--exclude"
-    "examples"
+    "--bins"
+    "--lib"
+    "--examples"
     "--exclude"
     "zenoh-backend-example"
     "--exclude"
@@ -34,6 +34,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = false;
 
+  preInstall = ''
+    cp -r $releaseDir/examples/* $tmpDir/
+    bins=$(find $tmpDir \
+      -maxdepth 1 \
+      -type f \
+      -executable \
+      -regextype posix-extended \
+      ! -regex ".*\.(so\.[0-9.]+|so|a|d|dylib)|.*-[0-9a-f]{16,}")
+  '';
+
   passthru.tests = {
     version = testers.testVersion {
       package = zenoh;
