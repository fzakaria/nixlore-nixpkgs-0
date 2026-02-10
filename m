From: "Rohit Singh" <Rohit1.Singh@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.httplib2: use standard CA bundle
Date: Tue, 10 Feb 2026 13:15:34 +0000
Message-ID: <489081.patch.407dae8c4f49@nixpkgs.nixlore.dev>
In-Reply-To: <489081@nixpkgs.nixlore.dev>
References: <489081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489081/commits/407dae8c4f49c4ccc8c260ba668ffeffbf769b00
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httplib2/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index 780fff3ba1a9..f97e4e6e144f 100644
--- a/pkgs/development/python-modules/httplib2/default.nix
+++ b/pkgs/development/python-modules/httplib2/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  cacert,
   cryptography,
   fetchFromGitHub,
   mock,
@@ -11,6 +12,7 @@
   pytest-randomly,
   pytest-timeout,
   pytestCheckHook,
+  python,
   six,
 }:
 
@@ -60,6 +62,12 @@ buildPythonPackage rec {
 
   disabledTestPaths = [ "python2" ];
 
+  # Replace the bundled cacerts.txt with the one from cacert.
+  postFixup = ''
+    rm $out/${python.sitePackages}/httplib2/cacerts.txt
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/${python.sitePackages}/httplib2/cacerts.txt
+  '';
+
   pythonImportsCheck = [ "httplib2" ];
 
   meta = {
