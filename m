From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blivet: fix dbus dependency
Date: Sat, 21 Mar 2026 06:44:18 +0000
Message-ID: <501855.patch.3ec8c912e8c5@nixpkgs.nixlore.dev>
In-Reply-To: <501855@nixpkgs.nixlore.dev>
References: <501855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501855/commits/3ec8c912e8c546366c74aec56b409653602d732f
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build was failing because stratisd builds were failing, but it uncovered an underlying issue that python3Packages.dasbus was not not available. This changes out that dependency.

This also designates that the project is using pyproject, as it moved to that from setup.py recently.
---
 pkgs/development/python-modules/blivet/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index add1c66a51f5..80289a58d0ab 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -8,7 +8,7 @@
   libblockdev,
   bytesize,
   pyudev,
-  dbus-python,
+  dasbus,
   util-linux,
   kmod,
   libndctl,
@@ -27,6 +27,7 @@
   multipath-tools,
   dracut,
   stratisd,
+  setuptools,
 }:
 
 let
@@ -35,7 +36,9 @@ in
 buildPythonPackage rec {
   pname = "blivet";
   version = "3.13.1";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "storaged-project";
@@ -62,7 +65,7 @@ buildPythonPackage rec {
     libblockdevPython
     bytesize
     pyudev
-    dbus-python
+    dasbus
     util-linux
     kmod
     libndctl
