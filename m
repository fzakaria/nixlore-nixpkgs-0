From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python313Packages.dbus-deviation: remove unused setuptools_git dep, modernize
Date: Thu, 31 Jul 2025 00:43:45 +0000
Message-ID: <429719.patch.203e523ab708@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/203e523ab70844ea230fd7505511c7e5924c5a9b
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (via hotdoc) drops git's reverse closure by another 3.7k builds per Linux.
---
 .../python-modules/dbus-deviation/default.nix       | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-deviation/default.nix b/pkgs/development/python-modules/dbus-deviation/default.nix
index 3f455b68a961..158bf7f5d11b 100644
--- a/pkgs/development/python-modules/dbus-deviation/default.nix
+++ b/pkgs/development/python-modules/dbus-deviation/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   lxml,
   setuptools,
-  setuptools-git,
 }:
 
 buildPythonPackage rec {
@@ -18,15 +17,13 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    sed -i "/'sphinx',/d" setup.py
+    substituteInPlace setup.py \
+      --replace-fail "'setuptools_git >= 0.3'," "" \
+      --replace-fail "'sphinx'," ""
   '';
 
-  nativeBuildInputs = [
-    setuptools
-    setuptools-git
-  ];
-
-  propagatedBuildInputs = [ lxml ];
+  build-system = [ setuptools ];
+  dependencies = [ lxml ];
 
   pythonImportsCheck = [ "dbusdeviation" ];
 
