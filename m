From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esptool: fix esptool import for entrypoints
Date: Thu, 21 Aug 2025 14:50:49 +0000
Message-ID: <435591.patch.21a14ae8ccad@nixpkgs.nixlore.dev>
In-Reply-To: <435591@nixpkgs.nixlore.dev>
References: <435591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435591/commits/21a14ae8ccade36d76d0ca61e565192c8e82b821
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The .py entrypoints are deprecated anyway and they cause us trouble,
because the wrapper tries to import esptool and finds $out/bin/esptool.py
instead of the library in site-packages.
---
 pkgs/by-name/es/esptool/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/es/esptool/package.nix b/pkgs/by-name/es/esptool/package.nix
index 171d821d561b..26f6b800c399 100644
--- a/pkgs/by-name/es/esptool/package.nix
+++ b/pkgs/by-name/es/esptool/package.nix
@@ -43,6 +43,10 @@ python3Packages.buildPythonApplication rec {
     hsm = [ python-pkcs11 ];
   };
 
+  postInstall = ''
+    rm -v $out/bin/*.py
+  '';
+
   nativeCheckInputs =
     with python3Packages;
     [
@@ -62,6 +66,15 @@ python3Packages.buildPythonApplication rec {
     "host_test"
   ];
 
+  disabledTests = [
+    # remove the deprecated .py entrypoints, because our wrapper tries to
+    # import esptool and finds esptool.py in $out/bin, which breaks.
+    "test_esptool_py"
+    "test_espefuse_py"
+    "test_espsecure_py"
+    "test_esp_rfc2217_server_py"
+  ];
+
   postCheck = ''
     export SOFTHSM2_CONF=$(mktemp)
     echo "directories.tokendir = $(mktemp -d)" > "$SOFTHSM2_CONF"
