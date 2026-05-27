From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wapiti-arsenic: migrate to finalAttrs
Date: Wed, 27 May 2026 10:16:54 +0000
Message-ID: <524794.patch.7a9570ad49e8@nixpkgs.nixlore.dev>
In-Reply-To: <524794@nixpkgs.nixlore.dev>
References: <524794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524794/commits/7a9570ad49e876693911885c9d6f4d5625b36159
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/wapiti-arsenic/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wapiti-arsenic/default.nix b/pkgs/development/python-modules/wapiti-arsenic/default.nix
index 000ee16faa1d..c978b12a01ed 100644
--- a/pkgs/development/python-modules/wapiti-arsenic/default.nix
+++ b/pkgs/development/python-modules/wapiti-arsenic/default.nix
@@ -11,14 +11,14 @@
   packaging,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "wapiti-arsenic";
   version = "28.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "wapiti_arsenic";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-snIKEdrBOIfPeHkVLv0X5lsBzDbOtDrbOj4m8UNCj60=";
   };
 
@@ -45,8 +45,8 @@ buildPythonPackage rec {
   meta = {
     description = "Asynchronous WebDriver client";
     homepage = "https://github.com/wapiti-scanner/arsenic";
-    changelog = "https://github.com/wapiti-scanner/arsenic/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/wapiti-scanner/arsenic/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
