From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cynthion: make udev rules accessible
Date: Fri, 22 Aug 2025 22:03:12 +0000
Message-ID: <436000.patch.1df0ced67d39@nixpkgs.nixlore.dev>
In-Reply-To: <436000@nixpkgs.nixlore.dev>
References: <436000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436000/commits/1df0ced67d397927921987e163c3fbcd58c2c191
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy udev rules to an output path searched by the NixOS option
services.udev.packages.
---
 pkgs/development/python-modules/cynthion/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
index f0d8d55b6c94..77d51cdeeb98 100644
--- a/pkgs/development/python-modules/cynthion/default.nix
+++ b/pkgs/development/python-modules/cynthion/default.nix
@@ -23,6 +23,7 @@
 
   # tests
   pytestCheckHook,
+  udevCheckHook,
 }:
 buildPythonPackage rec {
   pname = "cynthion";
@@ -44,6 +45,8 @@ buildPythonPackage rec {
       --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
   '';
 
+  nativeBuildInputs = [ udevCheckHook ];
+
   build-system = [
     setuptools
   ];
@@ -72,6 +75,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cynthion" ];
 
+  # Make udev rules available for NixOS option services.udev.packages
+  postInstall = ''
+    install -Dm444 \
+      -t $out/lib/udev/rules.d \
+      build/lib/cynthion/assets/54-cynthion.rules
+  '';
+
   meta = {
     description = "Python package and utilities for the Great Scott Gadgets Cynthion USB Test Instrument";
     homepage = "https://github.com/greatscottgadgets/cynthion";
