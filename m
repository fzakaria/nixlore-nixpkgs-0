From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_python3Packages.xmlsec:_fix_build_with_xmlsec_?= =?utf-8?q?=E2=89=A51.3.11?=
Date: Sun, 06 Sep 2026 15:48:19 +0000
Message-ID: <560583.patch.fcce7ff567e1@nixpkgs.nixlore.dev>
In-Reply-To: <560583@nixpkgs.nixlore.dev>
References: <560583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560583/commits/fcce7ff567e1237461bec14d032c970fbe345010
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlsec/package.nix            | 60 ++++++++++---------
 .../python-modules/xmlsec/default.nix         | 15 +++++
 2 files changed, 47 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/xm/xmlsec/package.nix b/pkgs/by-name/xm/xmlsec/package.nix
index 3addd0afb5fc..6f9fa280756c 100644
--- a/pkgs/by-name/xm/xmlsec/package.nix
+++ b/pkgs/by-name/xm/xmlsec/package.nix
@@ -9,6 +9,7 @@
   openssl,
   nss,
   lib,
+  python3Packages,
   runCommandCC,
   writeText,
 }:
@@ -76,34 +77,37 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "lib/xmlsec1Conf.sh" "$dev"
   '';
 
-  passthru.tests.libxmlsec1-crypto =
-    runCommandCC "libxmlsec1-crypto-test"
-      {
-        nativeBuildInputs = [ pkg-config ];
-        buildInputs = [
-          finalAttrs.finalPackage
-          libxml2
-          libxslt
-          libtool
-        ];
-      }
-      ''
-        $CC $(pkg-config --cflags --libs xmlsec1) -o crypto-test ${writeText "crypto-test.c" ''
-          #include <xmlsec/xmlsec.h>
-          #include <xmlsec/crypto.h>
-
-          int main(int argc, char **argv) {
-            return xmlSecInit() ||
-              xmlSecCryptoDLLoadLibrary(argc > 1 ? argv[1] : 0) ||
-              xmlSecCryptoInit();
-          }
-        ''}
-
-        for crypto in "" gnutls nss openssl; do
-          ./crypto-test $crypto
-        done
-        touch $out
-      '';
+  passthru.tests = {
+    python-xmlsec = python3Packages.xmlsec;
+    libxmlsec1-crypto =
+      runCommandCC "libxmlsec1-crypto-test"
+        {
+          nativeBuildInputs = [ pkg-config ];
+          buildInputs = [
+            finalAttrs.finalPackage
+            libxml2
+            libxslt
+            libtool
+          ];
+        }
+        ''
+          $CC $(pkg-config --cflags --libs xmlsec1) -o crypto-test ${writeText "crypto-test.c" ''
+            #include <xmlsec/xmlsec.h>
+            #include <xmlsec/crypto.h>
+
+            int main(int argc, char **argv) {
+              return xmlSecInit() ||
+                xmlSecCryptoDLLoadLibrary(argc > 1 ? argv[1] : 0) ||
+                xmlSecCryptoInit();
+            }
+          ''}
+
+          for crypto in "" gnutls nss openssl; do
+            ./crypto-test $crypto
+          done
+          touch $out
+        '';
+  };
 
   meta = {
     description = "XML Security Library in C based on libxml2";
diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
index 81f4571b32e6..ab677396f6df 100644
--- a/pkgs/development/python-modules/xmlsec/default.nix
+++ b/pkgs/development/python-modules/xmlsec/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   pkgconfig,
@@ -38,6 +39,20 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-p3V75DLUI2PKdharP3/0HrKOgma9Kh3lAOZLRAQjo80=";
   };
 
+  patches = [
+    # https://github.com/lsh123/xmlsec/issues/1148
+    # https://github.com/xmlsec/python-xmlsec/pull/422
+    (fetchpatch {
+      name = "xmlsec-1.3.11-test-compatibility.patch";
+      url = "https://github.com/xmlsec/python-xmlsec/commit/5e8b4e6aa133c358b8aaf8e17ceb5b3b7fea78e8.patch";
+      includes = [
+        "src/*"
+        "tests/*"
+      ];
+      hash = "sha256-+J2L6oq802/534qIDvFqsWYfn9LExRlXXIeDvVqZEYk=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "lxml==" "lxml>=" \
