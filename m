From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ministream: split `dev` output
Date: Sun, 08 Nov 2026 00:15:43 +0000
Message-ID: <584765.patch.649936e7421a@nixpkgs.nixlore.dev>
In-Reply-To: <584765@nixpkgs.nixlore.dev>
References: <584765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584765/commits/649936e7421ae56b4e71ef71412efb4ebfabf95a
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/ministream/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/ministream/package.nix b/pkgs/by-name/mi/ministream/package.nix
index 51e50bd5a934..e32cb96de15f 100644
--- a/pkgs/by-name/mi/ministream/package.nix
+++ b/pkgs/by-name/mi/ministream/package.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   __structuredAttrs = true;
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   nativeBuildInputs = [
     meson
@@ -50,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
+      package = finalAttrs.finalPackage.dev;
       versionCheck = true;
     };
     updateScript = gnome.updateScript {
