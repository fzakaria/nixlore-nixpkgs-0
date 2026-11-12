From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mill-local: migrate to finalAttrs
Date: Thu, 12 Nov 2026 07:07:11 +0000
Message-ID: <587052.patch.5294908690aa@nixpkgs.nixlore.dev>
In-Reply-To: <587052@nixpkgs.nixlore.dev>
References: <587052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587052/commits/5294908690aaef0478091c10a4e4bb0def5c1dda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mill-local/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mill-local/default.nix b/pkgs/development/python-modules/mill-local/default.nix
index 8654f5ff62a4..f4c56a518b88 100644
--- a/pkgs/development/python-modules/mill-local/default.nix
+++ b/pkgs/development/python-modules/mill-local/default.nix
@@ -7,7 +7,7 @@
   setuptools_80,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mill-local";
   version = "0.7.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyMillLocal";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-KlytsnjzeWJGF2k+vBhj75AMNxTfCiboF/xV7ROzSRs=";
   };
 
@@ -34,8 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module to communicate locally with Mill heaters";
     homepage = "https://github.com/Danielhiversen/pyMillLocal";
-    changelog = "https://github.com/Danielhiversen/pyMillLocal/releases/tag/${src.tag}";
+    changelog = "https://github.com/Danielhiversen/pyMillLocal/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
