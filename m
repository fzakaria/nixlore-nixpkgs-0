From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fqdn: migrate to finalAttrs
Date: Wed, 30 Sep 2026 11:17:30 +0000
Message-ID: <568601.patch.89035e4f5144@nixpkgs.nixlore.dev>
In-Reply-To: <568601@nixpkgs.nixlore.dev>
References: <568601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568601/commits/89035e4f5144bb20e7ceac4a6beb13a49dfd4465
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fqdn/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fqdn/default.nix b/pkgs/development/python-modules/fqdn/default.nix
index adb72ed28334..34822768bf48 100644
--- a/pkgs/development/python-modules/fqdn/default.nix
+++ b/pkgs/development/python-modules/fqdn/default.nix
@@ -7,7 +7,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fqdn";
   version = "1.6.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ypcrts";
     repo = "fqdn";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-NwWX4qJWBQuP4gdPOuGVnx56IH2b6cfaBXIIK9uvi98=";
   };
 
@@ -31,8 +31,8 @@ buildPythonPackage rec {
   meta = {
     description = "RFC-compliant FQDN validation and manipulation";
     homepage = "https://github.com/ypcrts/fqdn";
-    changelog = "https://github.com/ypcrts/fqdn/releases/tag/v${version}";
+    changelog = "https://github.com/ypcrts/fqdn/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
