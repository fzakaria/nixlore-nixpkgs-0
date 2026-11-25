From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.actdiag: use finalAttrs
Date: Wed, 25 Nov 2026 14:56:00 +0000
Message-ID: <593116.patch.782bd33066e9@nixpkgs.nixlore.dev>
In-Reply-To: <593116@nixpkgs.nixlore.dev>
References: <593116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593116/commits/782bd33066e92dd0d15fca263af32bc5d0cced23
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/actdiag/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/actdiag/default.nix b/pkgs/development/python-modules/actdiag/default.nix
index 2f25a2f79e2c..2bc793dab2ad 100644
--- a/pkgs/development/python-modules/actdiag/default.nix
+++ b/pkgs/development/python-modules/actdiag/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "actdiag";
   version = "3.0.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "blockdiag";
     repo = "actdiag";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-WmprkHOgvlsOIg8H77P7fzEqxGnj6xaL7Df7urRkg3o=";
   };
 
@@ -40,10 +40,10 @@ buildPythonPackage rec {
   meta = {
     description = "Generate activity-diagram image from spec-text file (similar to Graphviz)";
     homepage = "http://blockdiag.com/";
-    changelog = "https://github.com/blockdiag/actdiag/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/blockdiag/actdiag/blob/${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bjornfor ];
     mainProgram = "actdiag";
     platforms = lib.platforms.unix;
   };
-}
+})
