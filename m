From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tabbyapi: 0-unstable-2026-08-08 -> 0-unstable-2026-09-07
Date: Thu, 10 Sep 2026 16:59:29 +0000
Message-ID: <561953.patch.5157bde18d09@nixpkgs.nixlore.dev>
In-Reply-To: <561953@nixpkgs.nixlore.dev>
References: <561953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561953/commits/5157bde18d091dd7f3bb2968ff03f750df7f8f4a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 19e49d74defe785e13104c5cff8d520a42a4c39d)
---
 pkgs/by-name/ta/tabbyapi/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
index 74680320bd80..74fcf6722359 100644
--- a/pkgs/by-name/ta/tabbyapi/package.nix
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "tabbyapi";
-  version = "0-unstable-2026-08-08";
+  version = "0-unstable-2026-09-07";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theroyallab";
     repo = "tabbyAPI";
-    rev = "3d2848d03184344664b9a8ed7685033e87744742";
-    hash = "sha256-gmvr8d0vGlkFcSbjSvECGiYWM69Y2c8ZWqL59+s34Yw=";
+    rev = "92198cca1aa48f83121027f5b9058c24d7c2d894";
+    hash = "sha256-IQDsfTnIcaVmxk58Q8StEPS4O7LQwPVie6b04BWoeeQ=";
   };
 
   build-system = with python3Packages; [
@@ -90,6 +90,10 @@ python3Packages.buildPythonApplication {
   postInstall = ''
     cp *.py $out/${python3Packages.python.sitePackages}/
     cp -r {common,endpoints,backends,templates} $out/${python3Packages.python.sitePackages}/
+
+    # They are wanted during runtime
+    mkdir -p $out/share/tabbyapi
+    cp -r sampler_overrides $out/share/tabbyapi/
   '';
 
   postFixup = ''
