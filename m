From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thonny: 5.0.0 -> 5.0.1, add nix-update-script
Date: Mon, 02 Nov 2026 11:37:36 +0000
Message-ID: <582196.patch.013eca8b7af8@nixpkgs.nixlore.dev>
In-Reply-To: <582196@nixpkgs.nixlore.dev>
References: <582196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582196/commits/013eca8b7af89b7d6b35eb7b559dfbc431da8e15
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thonny/thonny/compare/v5.0.0...v5.0.1
---
 pkgs/by-name/th/thonny/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thonny/package.nix b/pkgs/by-name/th/thonny/package.nix
index 9206807932ed..80b27407bbc5 100644
--- a/pkgs/by-name/th/thonny/package.nix
+++ b/pkgs/by-name/th/thonny/package.nix
@@ -6,18 +6,19 @@
   makeDesktopItem,
   copyDesktopItems,
   desktopToDarwinBundle,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "thonny";
-  version = "5.0.0";
+  version = "5.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thonny";
     repo = "thonny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gvYf42QHoMHvowSb1nk2/VQmVWaXK+Cb89zqw0BWljo=";
+    hash = "sha256-idj/07oAY54bpuQWDTslJ/crE0yw6Th1pZeHq4fFzBU=";
   };
 
   nativeBuildInputs = [
@@ -80,6 +81,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "thonny" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Python IDE for beginners";
     longDescription = ''
