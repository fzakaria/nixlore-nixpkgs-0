From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.bleak-esphome: 3.4.0 -> 3.4.1
Date: Mon, 26 Jan 2026 10:39:08 +0000
Message-ID: <483940.patch.4b9fc46d7881@nixpkgs.nixlore.dev>
In-Reply-To: <483940@nixpkgs.nixlore.dev>
References: <483940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483940/commits/4b9fc46d788193287305d4b8e3b414f52283a56e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bluetooth-devices/bleak-esphome/blob/v3.4.1/CHANGELOG.md
---
 .../python-modules/bleak-esphome/default.nix        | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/bleak-esphome/default.nix b/pkgs/development/python-modules/bleak-esphome/default.nix
index 7c3f3e36e7bc..8f1919dd0832 100644
--- a/pkgs/development/python-modules/bleak-esphome/default.nix
+++ b/pkgs/development/python-modules/bleak-esphome/default.nix
@@ -7,7 +7,6 @@
   buildPythonPackage,
   cython,
   fetchFromGitHub,
-  fetchpatch,
   habluetooth,
   lru-dict,
   poetry-core,
@@ -20,24 +19,16 @@
 
 buildPythonPackage rec {
   pname = "bleak-esphome";
-  version = "3.4.0";
+  version = "3.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bluetooth-devices";
     repo = "bleak-esphome";
     tag = "v${version}";
-    hash = "sha256-BFF4SqJxrQ+aaFtrNqS9fNqTV2Q+pOu5FFdYKeHkKj8=";
+    hash = "sha256-unVo56W/zS8qgU3AC9nxosfO5jlx8zgYoTZZehkcBiQ=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "bleak-2.0.0-compat.patch";
-      url = "https://github.com/Bluetooth-Devices/bleak-esphome/commit/a186eca427d1c0924ce29cbb46cde876e0c6e246.patch";
-      hash = "sha256-QPyN/k/xG03rZqYbexzN1GJaAqOe5FqfrDJ2fjiIkJs=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools>=75.8.2" setuptools
