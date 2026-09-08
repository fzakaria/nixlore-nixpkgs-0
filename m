From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyblackbird: 0.6 -> 0.10
Date: Tue, 08 Sep 2026 07:26:50 +0000
Message-ID: <561172.patch.18df3ae8b9b2@nixpkgs.nixlore.dev>
In-Reply-To: <561172@nixpkgs.nixlore.dev>
References: <561172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561172/commits/18df3ae8b9b209bb6e1089e3b87eb2c157240676
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/koolsb/pyblackbird/releases/tag/0.10
---
 .../python-modules/pyblackbird/default.nix      | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyblackbird/default.nix b/pkgs/development/python-modules/pyblackbird/default.nix
index b8689e83a0d7..b30e349c037b 100644
--- a/pkgs/development/python-modules/pyblackbird/default.nix
+++ b/pkgs/development/python-modules/pyblackbird/default.nix
@@ -2,26 +2,25 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pyserial,
-  pyserial-asyncio,
+  serialx,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyblackbird";
-  version = "0.6";
-  format = "setuptools";
+  version = "0.10";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "koolsb";
     repo = "pyblackbird";
     tag = version;
-    hash = "sha256-+ehzrr+RrwFKOOuxBq3+mwnuMPxZFV4QTZG1IRgsbLc=";
+    hash = "sha256-0XkHSRLHKAaem9qMr4Qac1YA2txci/SDgA0kfXMeiM0=";
   };
 
-  propagatedBuildInputs = [
-    pyserial
-    pyserial-asyncio
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ serialx ];
 
   # Test setup try to create a serial port
   doCheck = false;
