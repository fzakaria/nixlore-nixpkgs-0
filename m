From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dj-search-url: format to pyproject, fix license
Date: Mon, 10 Aug 2026 01:55:22 +0000
Message-ID: <550974.patch.297d90562700@nixpkgs.nixlore.dev>
In-Reply-To: <550974@nixpkgs.nixlore.dev>
References: <550974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550974/commits/297d905627000a41086bc2d863b26d7d9b4992b1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/pull/550972

License is BSD2, not BSD0.
---
 .../development/python-modules/dj-search-url/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dj-search-url/default.nix b/pkgs/development/python-modules/dj-search-url/default.nix
index 72eb88df71c4..c38fec8ec2c9 100644
--- a/pkgs/development/python-modules/dj-search-url/default.nix
+++ b/pkgs/development/python-modules/dj-search-url/default.nix
@@ -2,22 +2,25 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   version = "0.1";
-  format = "setuptools";
   pname = "dj-search-url";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "424d1a5852500b3c118abfdd0e30b3e0016fe68e7ed27b8553a67afa20d4fb40";
+    hash = "sha256-Qk0aWFJQCzwRir/dDjCz4AFv5o5+0nuFU6Z6+iDU+0A=";
   };
 
+  build-system = [ setuptools ];
+
   meta = {
     homepage = "https://github.com/dstufft/dj-search-url";
     description = "Use Search URLs in your Django Haystack Application";
-    license = lib.licenses.bsd0;
+    license = lib.licenses.bsd2;
     maintainers = [ ];
   };
 }
