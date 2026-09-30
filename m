From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adafruit-pureio: 1.1.11 -> 1.1.12
Date: Wed, 30 Sep 2026 19:31:55 +0000
Message-ID: <568770.patch.16be726cf1b8@nixpkgs.nixlore.dev>
In-Reply-To: <568770@nixpkgs.nixlore.dev>
References: <568770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568770/commits/16be726cf1b8ed29d19282178599ce8919bbb510
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/adafruit/Adafruit_Python_PureIO/releases/tag/1.1.12
---
 .../adafruit-pureio/default.nix               | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-pureio/default.nix b/pkgs/development/python-modules/adafruit-pureio/default.nix
index d690991c3c34..33c08d4b6905 100644
--- a/pkgs/development/python-modules/adafruit-pureio/default.nix
+++ b/pkgs/development/python-modules/adafruit-pureio/default.nix
@@ -1,22 +1,26 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools-scm,
+  pyprojectVersionPatchHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "adafruit-pureio";
-  version = "1.1.11";
+  version = "1.1.12";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "Adafruit_PureIO";
-    inherit version;
-    hash = "sha256-xM+7NlcxlC0fEJKhFvR9/a4K7xjFsn8QcrWCStXqjHw=";
+  src = fetchFromGitHub {
+    owner = "adafruit";
+    repo = "Adafruit_Python_PureIO";
+    tag = finalAttrs.version;
+    hash = "sha256-yuDPQ30W8tU6kdruE3I0estRIoMU0RyXlowXsgP2r1I=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   # Physical SMBus is not present
   doCheck = false;
@@ -26,8 +30,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python interface to Linux IO including I2C and SPI";
     homepage = "https://github.com/adafruit/Adafruit_Python_PureIO";
-    changelog = "https://github.com/adafruit/Adafruit_Python_PureIO/releases/tag/${version}";
+    changelog = "https://github.com/adafruit/Adafruit_Python_PureIO/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
