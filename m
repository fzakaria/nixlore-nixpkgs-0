From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.libpcap: 1.11.0b8 -> 1.11.0b25
Date: Sun, 14 Sep 2025 05:06:29 +0000
Message-ID: <442812.patch.5fedfee62695@nixpkgs.nixlore.dev>
In-Reply-To: <442812@nixpkgs.nixlore.dev>
References: <442812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442812/commits/5fedfee626954701beb4188e98d16fa53bebb311
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/karpierz/libpcap/blob/1.11.0b25/CHANGES.rst
---
 pkgs/development/python-modules/libpcap/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/libpcap/default.nix b/pkgs/development/python-modules/libpcap/default.nix
index d23996cb0034..7ac9f785a71e 100644
--- a/pkgs/development/python-modules/libpcap/default.nix
+++ b/pkgs/development/python-modules/libpcap/default.nix
@@ -13,18 +13,17 @@
 
 buildPythonPackage rec {
   pname = "libpcap";
-  version = "1.11.0b8";
-  format = "pyproject";
+  version = "1.11.0b25";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
-    extension = "zip";
-    hash = "sha256-6XhEVOO2Z2rFZiMz4d32tTR+xUu1KdMdDjChmt2wsQo=";
+    hash = "sha256-GzrTqpkiKJjWBuZ7ez707BGZez9wXB96psygDQykO6c=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   # tox is listed in build requirements but not actually used to build
   # keeping it as a requirement breaks the build unnecessarily
@@ -36,7 +35,7 @@ buildPythonPackage rec {
     EOF
   '';
 
-  propagatedBuildInputs = [
+  buildInputs = [
     dbus.lib
     pkgsLibpcap
     pkg-about
