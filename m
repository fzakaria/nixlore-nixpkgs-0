From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.paho-mqtt: disable failing tests
Date: Mon, 13 Jul 2026 09:36:13 +0000
Message-ID: <541370.patch.7b607fe8650e@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/7b607fe8650e336dec8cfa627edef17e04ed1e80
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream let key material used in tests exprie.
---
 pkgs/development/python-modules/paho-mqtt/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paho-mqtt/default.nix b/pkgs/development/python-modules/paho-mqtt/default.nix
index b0ea0015bb42..93e3d3fc5b5e 100644
--- a/pkgs/development/python-modules/paho-mqtt/default.nix
+++ b/pkgs/development/python-modules/paho-mqtt/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
@@ -63,6 +62,15 @@ buildPythonPackage rec {
     "test_01_zero_length_clientid"
   ];
 
+  disabledTestPaths = [
+    # Expired key material
+    # https://github.com/eclipse-paho/paho.mqtt.python/pull/854
+    "tests/lib/test_08_ssl_connect_alpn.py"
+    "tests/lib/test_08_ssl_connect_cert_auth.py"
+    "tests/lib/test_08_ssl_connect_cert_auth_pw.py"
+    "tests/lib/test_08_ssl_connect_no_auth.py"
+  ];
+
   meta = {
     changelog = "https://github.com/eclipse/paho.mqtt.python/blob/${src.rev}/ChangeLog.txt";
     description = "MQTT version 5.0/3.1.1 client class";
