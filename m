From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.zhong-hong-hvac: migrate to finalAttrs
Date: Fri, 11 Sep 2026 03:51:44 +0000
Message-ID: <562121.patch.2a687397ce8b@nixpkgs.nixlore.dev>
In-Reply-To: <562121@nixpkgs.nixlore.dev>
References: <562121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562121/commits/2a687397ce8b0ce99a9b8f0e59c7d8441df3b949
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zhong-hong-hvac/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zhong-hong-hvac/default.nix b/pkgs/development/python-modules/zhong-hong-hvac/default.nix
index 92814747777e..23b8cfc2406d 100644
--- a/pkgs/development/python-modules/zhong-hong-hvac/default.nix
+++ b/pkgs/development/python-modules/zhong-hong-hvac/default.nix
@@ -6,7 +6,7 @@
   poetry-core,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zhong-hong-hvac";
   version = "1.0.21";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "crhan";
     repo = "ZhongHongHVAC";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-epU8ll8CCgc6ICxKr0duebX8wrtnXOPvADftk8EJsdw=";
   };
 
@@ -30,8 +30,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for interfacing with ZhongHong HVAC controller";
     homepage = "https://github.com/crhan/ZhongHongHVAC";
-    changelog = "https://github.com/crhan/ZhongHongHVAC/releases/tag/v${version}";
+    changelog = "https://github.com/crhan/ZhongHongHVAC/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
-}
+})
