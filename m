From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wifite2: 2.7.0 -> 3.0.0
Date: Thu, 19 Nov 2026 20:17:57 +0000
Message-ID: <590578.patch.0070708623b1@nixpkgs.nixlore.dev>
In-Reply-To: <590578@nixpkgs.nixlore.dev>
References: <590578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590578/commits/0070708623b106242419b3830e6fabdf0aa389dc
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wifite2/package.nix | 32 +++++++++++++++++------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/wi/wifite2/package.nix b/pkgs/by-name/wi/wifite2/package.nix
index 584a614e3dbb..b528449edc70 100644
--- a/pkgs/by-name/wi/wifite2/package.nix
+++ b/pkgs/by-name/wi/wifite2/package.nix
@@ -9,6 +9,8 @@
   reaverwps-t6x,
   cowpatty,
   hashcat,
+  iptables,
+  iproute2,
   hcxtools,
   hcxdumptool,
   which,
@@ -21,39 +23,42 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "wifite2";
-  version = "2.7.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kimocoder";
     repo = "wifite2";
     rev = version;
-    hash = "sha256-G2AKKZUDS2UQm95TEhGJIucyMRcm7oL0d3J8uduEQhw=";
+    hash = "sha256-zAVZuVpl2/zR7AMkYbpUABWIcUbnUZqXaJa0DSa1VW8=";
   };
-
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [
+    setuptools
+    poetry-core
+  ];
 
   patches = [
     (fetchpatch {
-      url = "https://salsa.debian.org/pkg-security-team/wifite/raw/debian/2.7.0-1/debian/patches/Disable-aircrack-failing-test.patch";
+      url = "https://salsa.debian.org/pkg-security-team/wifite/raw/debian/3.0.0-1/debian/patches/Disable-aircrack-failing-test.patch";
       hash = "sha256-BUAowBajfnZ1x6Z3Ce3L0rAERv7v/KrdHcdvKxTxSrM=";
     })
     (fetchpatch {
-      url = "https://salsa.debian.org/pkg-security-team/wifite/raw/debian/2.7.0-1/debian/patches/Disable-two-failing-tests.patch";
+      url = "https://salsa.debian.org/pkg-security-team/wifite/raw/debian/3.0.0-1/debian/patches/Disable-two-failing-tests.patch";
       hash = "sha256-wCwfNkF/GvOU5FWPmQ3dJ4Txthz9T9TO2xhSL5vllQc=";
     })
-    (fetchpatch {
-      url = "https://salsa.debian.org/pkg-security-team/wifite/raw/debian/2.7.0-1/debian/patches/fix-for-new-which.patch";
-      hash = "sha256-8xs+O2ILSRcvsw2pyx2gEBFHdduoI+xmUvDBchKz2Qs=";
-    })
   ];
 
   dependencies = with python3Packages; [
     chardet
     scapy
+    rich
+    requests
+  ];
+  pythonRemoveDeps = [
+    "argparse"
+    "setuptools"
+    "chardet"
   ];
-
-  pythonRemoveDeps = [ "argparse" ];
 
   propagatedBuildInputs = [
     aircrack-ng
@@ -63,6 +68,8 @@ python3Packages.buildPythonApplication rec {
     hashcat
     hcxtools
     hcxdumptool
+    iproute2
+    iptables
     wirelesstools
     which
     bully
@@ -73,7 +80,6 @@ python3Packages.buildPythonApplication rec {
   ];
 
   nativeCheckInputs = propagatedBuildInputs ++ [ python3Packages.pytestCheckHook ];
-
   meta = {
     homepage = "https://github.com/kimocoder/wifite2";
     description = "Rewrite of the popular wireless network auditor, wifite";
