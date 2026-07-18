From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wifite2: migrate to pyproject
Date: Sat, 18 Jul 2026 21:54:35 +0000
Message-ID: <543335.patch.927370f46c8e@nixpkgs.nixlore.dev>
In-Reply-To: <543335@nixpkgs.nixlore.dev>
References: <543335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543335/commits/927370f46c8e9e9306863e77382a25403321f7d2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wifite2/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/wi/wifite2/package.nix b/pkgs/by-name/wi/wifite2/package.nix
index 41426beb1c9a..584a614e3dbb 100644
--- a/pkgs/by-name/wi/wifite2/package.nix
+++ b/pkgs/by-name/wi/wifite2/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   fetchpatch,
-  python3,
   python3Packages,
   wirelesstools,
   aircrack-ng,
@@ -20,16 +19,10 @@
   macchanger,
 }:
 
-let
-  pythonDependencies = with python3Packages; [
-    chardet
-    scapy
-  ];
-in
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "wifite2";
   version = "2.7.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kimocoder";
@@ -38,6 +31,8 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-G2AKKZUDS2UQm95TEhGJIucyMRcm7oL0d3J8uduEQhw=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   patches = [
     (fetchpatch {
       url = "https://salsa.debian.org/pkg-security-team/wifite/raw/debian/2.7.0-1/debian/patches/Disable-aircrack-failing-test.patch";
@@ -53,6 +48,13 @@ python3.pkgs.buildPythonApplication rec {
     })
   ];
 
+  dependencies = with python3Packages; [
+    chardet
+    scapy
+  ];
+
+  pythonRemoveDeps = [ "argparse" ];
+
   propagatedBuildInputs = [
     aircrack-ng
     wireshark-cli
@@ -68,10 +70,9 @@ python3.pkgs.buildPythonApplication rec {
     john
     iw
     macchanger
-  ]
-  ++ pythonDependencies;
+  ];
 
-  nativeCheckInputs = propagatedBuildInputs ++ [ python3.pkgs.unittestCheckHook ];
+  nativeCheckInputs = propagatedBuildInputs ++ [ python3Packages.pytestCheckHook ];
 
   meta = {
     homepage = "https://github.com/kimocoder/wifite2";
