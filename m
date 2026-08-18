From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.impacket: fix makeWrapperArgs
Date: Tue, 18 Aug 2026 19:11:59 +0000
Message-ID: <554025.patch.6412b16c44f4@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/6412b16c44f4b822971d3b28a1d84d47618b076e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/impacket/default.nix       | 33 ++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/impacket/default.nix b/pkgs/development/python-modules/impacket/default.nix
index fef60de66c75..2194216166be 100644
--- a/pkgs/development/python-modules/impacket/default.nix
+++ b/pkgs/development/python-modules/impacket/default.nix
@@ -14,14 +14,33 @@
   setuptools,
   pytestCheckHook,
   six,
+  writeText,
 }:
-buildPythonPackage rec {
+let
+  opensslConf = writeText "openssl.conf" ''
+    openssl_conf = openssl_init
+
+    [openssl_init]
+    providers = provider_sect
+
+    [provider_sect]
+    default = default_sect
+    legacy = legacy_sect
+
+    [default_sect]
+    activate = 1
+
+    [legacy_sect]
+    activate = 1
+  '';
+in
+buildPythonPackage (finalAttrs: {
   pname = "impacket";
   version = "0.13.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-7ZHIAra+/2VGr9ImKUK8GhiLRnH7kex1HUah1m0ows8=";
   };
 
@@ -45,6 +64,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  makeWrapperArgs = [
+    "--set-default"
+    "OPENSSL_CONF"
+    "${opensslConf}"
+  ];
+
   pythonImportsCheck = [
     "impacket"
     "impacket.msada_guids"
@@ -61,9 +86,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/SecureAuthCorp/impacket";
     changelog =
       "https://github.com/fortra/impacket/releases/tag/impacket_"
-      + lib.replaceStrings [ "." ] [ "_" ] version;
+      + lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
     # Modified Apache Software License, Version 1.1
     license = lib.licenses.free;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
