From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.discid: build docs as well
Date: Mon, 30 Mar 2026 23:10:21 +0000
Message-ID: <505135.patch.98cc0cc2eb14@nixpkgs.nixlore.dev>
In-Reply-To: <505135@nixpkgs.nixlore.dev>
References: <505135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505135/commits/98cc0cc2eb14f1b1f6a796f544122eeba2a1b99c
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discid/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
index 5759b2a56acc..23f002b900ef 100644
--- a/pkgs/development/python-modules/discid/default.nix
+++ b/pkgs/development/python-modules/discid/default.nix
@@ -5,6 +5,9 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  sphinxHook,
+  sphinx-autodoc-typehints,
+  sphinx-rtd-theme,
 }:
 
 buildPythonPackage rec {
@@ -12,6 +15,11 @@ buildPythonPackage rec {
   version = "1.4.0";
   pyproject = true;
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-UP09tEXK60S593Y3d+1JaIw89GM9qZ00DCW5GUlrqLU=";
@@ -31,6 +39,12 @@ buildPythonPackage rec {
                   "_open_library('${libdiscid}/lib/libdiscid${extension}')"
     '';
 
+  nativeBuildInputs = [
+    sphinxHook
+    sphinx-autodoc-typehints
+    sphinx-rtd-theme
+  ];
+
   meta = {
     description = "Python binding of libdiscid";
     homepage = "https://python-discid.readthedocs.org/";
