From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.usb-monitor: migrate to pyproject
Date: Wed, 10 Jun 2026 15:05:41 +0000
Message-ID: <530397.patch.6f5414d428e6@nixpkgs.nixlore.dev>
In-Reply-To: <530397@nixpkgs.nixlore.dev>
References: <530397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530397/commits/6f5414d428e666f41977bca665736e7bde125b4b
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/usb-monitor/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/usb-monitor/default.nix b/pkgs/development/python-modules/usb-monitor/default.nix
index 23aff6cc4dff..263fae224053 100644
--- a/pkgs/development/python-modules/usb-monitor/default.nix
+++ b/pkgs/development/python-modules/usb-monitor/default.nix
@@ -1,14 +1,15 @@
 {
+  lib,
   buildPythonPackage,
   fetchPypi,
-  lib,
+  setuptools,
   pyudev,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "usb-monitor";
   version = "1.23";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -18,6 +19,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-7xZ30JLPduY0y2SHWI7fvZHB27FbNFAMczHMXnaXl88=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [ pyudev ];
 
   # has no tests
