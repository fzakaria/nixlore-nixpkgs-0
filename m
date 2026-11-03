From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pypdf: add Brotli extra
Date: Tue, 03 Nov 2026 00:12:12 +0000
Message-ID: <582482.patch.dfd899e72ff0@nixpkgs.nixlore.dev>
In-Reply-To: <582482@nixpkgs.nixlore.dev>
References: <582482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582482/commits/dfd899e72ff085ad203c20ce30d9e277adf376cd
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypdf/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 59126744a426..9a713fa3920e 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -13,6 +13,7 @@
 
   # optionals
   arabic-reshaper,
+  brotli,
   cryptography,
   fonttools,
   pillow,
@@ -23,7 +24,9 @@
   pytestCheckHook,
   pytest-timeout,
 }:
-
+let
+  brotliPackage = brotli;
+in
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
   version = "6.21.4";
@@ -57,7 +60,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = rec {
-    full = crypto ++ fonts ++ image ++ rtl_text;
+    full = crypto ++ fonts ++ image ++ rtl_text ++ brotli;
+    brotli = [ brotliPackage ];
     crypto = [ cryptography ];
     fonts = [ fonttools ];
     image = [ pillow ];
