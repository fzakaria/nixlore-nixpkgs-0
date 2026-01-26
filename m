From: "Mag1cByt3s" <ppeinecke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] impacket: enable OpenSSL legacy provider in wrappers
Date: Mon, 26 Jan 2026 04:05:56 +0000
Message-ID: <483866.patch.85eeceaed2a6@nixpkgs.nixlore.dev>
In-Reply-To: <483866@nixpkgs.nixlore.dev>
References: <483866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483866/commits/85eeceaed2a6195698a34018297cd3de74731baf
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/impacket/default.nix       | 27 ++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/impacket/default.nix b/pkgs/development/python-modules/impacket/default.nix
index e7282ace1c1e..3c89567959c7 100644
--- a/pkgs/development/python-modules/impacket/default.nix
+++ b/pkgs/development/python-modules/impacket/default.nix
@@ -11,11 +11,31 @@
   pyasn1-modules,
   pycryptodomex,
   pyopenssl,
+  python,
   setuptools,
   pytestCheckHook,
   six,
+  writeText,
 }:
 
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
 buildPythonPackage rec {
   pname = "impacket";
   version = "0.13.0";
@@ -46,7 +66,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pythonImportsCheck = [ "impacket" ];
+  makeWrapperArgs = [ "--set-default OPENSSL_CONF ${opensslConf}" ];
+
+  pythonImportsCheck = [
+    "impacket"
+    "impacket.msada_guids"
+  ];
 
   disabledTestPaths = [
     # Skip all RPC related tests
