From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] python3Packages.pynest2d: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 14:03:00 +0000
Message-ID: <564599.patch.848e26f68d32@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/848e26f68d323347c8dc6d60edf4853d7766267e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build was and is still broken
---
 pkgs/development/python-modules/pynest2d/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pynest2d/default.nix b/pkgs/development/python-modules/pynest2d/default.nix
index 632101695f72..92912a14f824 100644
--- a/pkgs/development/python-modules/pynest2d/default.nix
+++ b/pkgs/development/python-modules/pynest2d/default.nix
@@ -10,7 +10,7 @@
   distutils,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   version = "5.3.0";
   pname = "pynest2d";
   pyproject = false;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "pynest2d";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-J7QFzWvqOaUx4Gfi5VLLWi0hJIyfYc0Htu2CM7ze6xA=";
   };
 
@@ -33,8 +33,6 @@ buildPythonPackage rec {
     sip4
   ];
 
-  strictDeps = true;
-
   env.CLIPPER_PATH = clipper.out;
 
   postPatch = ''
@@ -47,4 +45,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.linux;
   };
-}
+})
