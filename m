From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.otxv2: migrate to finalAttrs
Date: Mon, 02 Mar 2026 05:54:15 +0000
Message-ID: <495714.patch.b1efe3bd69ac@nixpkgs.nixlore.dev>
In-Reply-To: <495714@nixpkgs.nixlore.dev>
References: <495714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495714/commits/b1efe3bd69ac14291c0db74a31581ec0f05fe63a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/otxv2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/otxv2/default.nix b/pkgs/development/python-modules/otxv2/default.nix
index 6dc9b8138e3c..3c32fe4e0eba 100644
--- a/pkgs/development/python-modules/otxv2/default.nix
+++ b/pkgs/development/python-modules/otxv2/default.nix
@@ -8,7 +8,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "otxv2";
   version = "1.5.12";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "AlienVault-OTX";
     repo = "OTX-Python-SDK";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-JAjBXNsX0Cuni+4L6I1RuaSfors5cBAZ2krPLhIFluY=";
   };
 
@@ -36,8 +36,8 @@ buildPythonPackage rec {
   meta = {
     description = "The Python SDK for AlienVault OTX";
     homepage = "https://github.com/AlienVault-OTX/OTX-Python-SDK";
-    changelog = "https://github.com/AlienVault-OTX/OTX-Python-SDK/releases/tag/${src.tag}";
+    changelog = "https://github.com/AlienVault-OTX/OTX-Python-SDK/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
