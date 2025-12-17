From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] whoogle-search: 0.9.4 -> 1.1.2
Date: Wed, 17 Dec 2025 14:33:36 +0000
Message-ID: <471685.patch.7855529432da@nixpkgs.nixlore.dev>
In-Reply-To: <471685@nixpkgs.nixlore.dev>
References: <471685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471685/commits/7855529432da3e24c3bfc6fa9409c2c45d70160b
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whoogle-search/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wh/whoogle-search/package.nix b/pkgs/by-name/wh/whoogle-search/package.nix
index 675f82cdb36e..edc3909aa25c 100644
--- a/pkgs/by-name/wh/whoogle-search/package.nix
+++ b/pkgs/by-name/wh/whoogle-search/package.nix
@@ -7,13 +7,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whoogle-search";
-  version = "0.9.4";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "whoogle_search";
     inherit (finalAttrs) version;
-    hash = "sha256-EvmNDU1hRUIy+CTwECLzIdcEjzcJgiiFYd2iMy0wDG0=";
+    hash = "sha256-1oPpCn9qeg/N/BA8Hv3+x4d7A5qEgcSI8i8B5XALQdw=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -22,15 +22,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
     attrs
     beautifulsoup4
     brotli
-    cachelib
+    cachetools
     certifi
     cffi
-    chardet
     click
     cryptography
     cssutils
     defusedxml
     flask
+    h11
+    httpcore
+    httpx
+    httpx.optional-dependencies.http2
+    httpx.optional-dependencies.socks
     idna
     itsdangerous
     jinja2
@@ -42,17 +46,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pycparser
     pyopenssl
     pyparsing
-    pysocks
+    pytest
     python-dateutil
-    requests
+    python-dotenv
     soupsieve
     stem
-    urllib3
     validators
     waitress
     wcwidth
     werkzeug
-    python-dotenv
   ];
 
   postInstall = ''
