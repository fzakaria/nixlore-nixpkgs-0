From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.filebytes: modernize
Date: Sun, 22 Mar 2026 10:26:55 +0000
Message-ID: <502166.patch.f52df0ff9309@nixpkgs.nixlore.dev>
In-Reply-To: <502166@nixpkgs.nixlore.dev>
References: <502166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502166/commits/f52df0ff93097dd82fc91e6919c58ab82ed47b4d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filebytes/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/filebytes/default.nix b/pkgs/development/python-modules/filebytes/default.nix
index 92866eedeaf2..533bede02047 100644
--- a/pkgs/development/python-modules/filebytes/default.nix
+++ b/pkgs/development/python-modules/filebytes/default.nix
@@ -3,17 +3,18 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "filebytes";
   version = "0.10.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sashs";
     repo = "filebytes";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8DGVCqWnEiqLCKWAYWrAjr50ZB6SMPMH+VqMqpALnVo=";
   };
 
@@ -26,10 +27,12 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [ setuptools ];
+
   meta = {
     homepage = "https://scoding.de/filebytes-introduction";
     license = lib.licenses.bsd3;
     description = "Scripts to parse ELF, PE, Mach-O and OAT (Android Runtime)";
     maintainers = with lib.maintainers; [ bennofs ];
   };
-}
+})
