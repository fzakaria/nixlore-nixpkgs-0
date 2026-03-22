From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.filebytes: fetch `src` from GitHub
Date: Sun, 22 Mar 2026 10:26:53 +0000
Message-ID: <502166.patch.fc1206e1f761@nixpkgs.nixlore.dev>
In-Reply-To: <502166@nixpkgs.nixlore.dev>
References: <502166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502166/commits/fc1206e1f7612e05f31583f264126602a69a0875
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filebytes/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/filebytes/default.nix b/pkgs/development/python-modules/filebytes/default.nix
index 2a7a73578ae0..7cc04c3f03cd 100644
--- a/pkgs/development/python-modules/filebytes/default.nix
+++ b/pkgs/development/python-modules/filebytes/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   fetchpatch,
 }:
 
@@ -10,9 +10,11 @@ buildPythonPackage rec {
   version = "0.10.2";
   format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0h97i6h525hg401dvvaa5krxi184qpvldbdn0izmirvr9pvh4hkn";
+  src = fetchFromGitHub {
+    owner = "sashs";
+    repo = "filebytes";
+    tag = "v${version}";
+    hash = "sha256-8DGVCqWnEiqLCKWAYWrAjr50ZB6SMPMH+VqMqpALnVo=";
   };
 
   patches = [
