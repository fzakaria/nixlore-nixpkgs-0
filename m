From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conduit: 0.9.7 -> 0.9.8
Date: Sat, 12 Sep 2026 18:58:37 +0000
Message-ID: <562667.patch.6adcef64cd8d@nixpkgs.nixlore.dev>
In-Reply-To: <562667@nixpkgs.nixlore.dev>
References: <562667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562667/commits/6adcef64cd8da8251bbfadbc72baa8307f8f0e84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conduit/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/conduit/package.nix b/pkgs/by-name/co/conduit/package.nix
index 21d7033120f5..bd2e23fdca72 100644
--- a/pkgs/by-name/co/conduit/package.nix
+++ b/pkgs/by-name/co/conduit/package.nix
@@ -15,14 +15,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "conduit";
-  version = "0.9.7";
+  version = "0.9.8";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "LLNL";
     repo = "conduit";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-DmnHGj6Q/i+wVNIbaTGrFX9f0Kry2X5bC7zahXv29I4=";
+    hash = "sha256-uGHOz15jv8RHM2JTuJpzppMBKCqMqoWX7w0QZqJ+h8c=";
   };
 
   nativeBuildInputs = [
@@ -73,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Simplified Data Exchange for HPC Simulations";
     homepage = "https://github.com/LLNL/conduit";
-    changelog = "https://github.com/LLNL/conduit/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/LLNL/conduit/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3Lbnl;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = lib.platforms.all;
