From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewaita: 1.0.8 -> 1.1.0
Date: Wed, 24 Dec 2025 04:16:48 +0000
Message-ID: <473651.c3688613220@nixpkgs.nixlore.dev>
In-Reply-To: <473651@nixpkgs.nixlore.dev>
References: <473651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473651#issuecomment-3688613220
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm well it seems to now depend on [fortune] which depends on [grizzled-python], both of which aren't currently packaged here and are seemingly not very maintained.

[fortune]: https://github.com/bmc/fortune
[grizzled-python]: https://github.com/bmc/grizzled-python

my current wip diff for those interested
```diff
diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index 620255b71b03..cb461ef5680d 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -12,7 +12,8 @@
   appstream-glib,
   blueprint-compiler,
   libadwaita,
-  libportal,
+  libportal-gtk4,
+  gtksourceview5,
   nix-update-script,
 }:
 let
@@ -51,12 +52,16 @@ python3Packages.buildPythonApplication {
 
   dependencies = with python3Packages; [
     pygobject3
+    pillow
+    numpy
+    fortune
   ];
 
   buildInputs = [
     libadwaita
     gtk4
-    libportal
+    libportal-gtk4
+    gtksourceview5
   ];
 
   dontWrapGApps = true;
diff --git a/pkgs/development/python-modules/fortune/default.nix b/pkgs/development/python-modules/fortune/default.nix
new file mode 100644
index 000000000000..ea802917e811
--- /dev/null
+++ b/pkgs/development/python-modules/fortune/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+let
+  version = "1.1.1";
+in
+buildPythonPackage {
+  pname = "fortune";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bmc";
+    repo = "fortune";
+    tag = "release-${version}";
+    hash = "sha256-CC0XaQtnj8c7E3WAR1ZexZ7mJxs/JjIp0QG5u7LgLCo=";
+  };
+
+  patches = [ ./python-312.patch ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ ];
+}
diff --git a/pkgs/development/python-modules/fortune/python-312.patch b/pkgs/development/python-modules/fortune/python-312.patch
new file mode 100644
index 000000000000..3469b19ea486
--- /dev/null
+++ b/pkgs/development/python-modules/fortune/python-312.patch
@@ -0,0 +1,12 @@
+diff --git a/setup.py b/setup.py
+index a374a0c..ff39e28 100644
+--- a/setup.py
++++ b/setup.py
+@@ -4,7 +4,6 @@ from setuptools import setup, find_packages
+
+ import sys
+ import os
+-import imp
+
+ # Load the long description
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa3fbf20a8f3..4d5dc31d5bdb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -75,6 +75,8 @@ self: super: with self; {
 
   adax = callPackage ../development/python-modules/adax { };
 
+  fortune = callPackage ../development/python-modules/fortune { };
+
   adax-local = callPackage ../development/python-modules/adax-local { };
 
   adb-enhanced = callPackage ../development/python-modules/adb-enhanced { };
```
