From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.httplib2: use cacert bundle instead of vendored CA file
Date: Wed, 21 Oct 2026 22:36:37 +0000
Message-ID: <577080.patch.8e60aed8faac@nixpkgs.nixlore.dev>
In-Reply-To: <577080@nixpkgs.nixlore.dev>
References: <577080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577080/commits/8e60aed8faacaa025a574bfa8df22c25340a502f
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
Co-authored-by: sinrohit-desco <Rohit1.Singh@deshaw.com>
---
 pkgs/development/python-modules/httplib2/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index bd7d596cecdc..95dbf21a48b4 100644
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
@@ -12,6 +13,7 @@
   pytest-randomly,
   pytest-timeout,
   pytestCheckHook,
+  python,
   setuptools,
   six,
 }:
@@ -63,6 +65,11 @@ buildPythonPackage (finalAttrs: {
     "test_connection_close"
   ];
 
+  postFixup = ''
+    rm $out/${python.sitePackages}/httplib2/cacerts.txt
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/${python.sitePackages}/httplib2/cacerts.txt
+  '';
+
   pythonImportsCheck = [ "httplib2" ];
 
   meta = {
