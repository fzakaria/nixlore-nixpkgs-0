From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.granian: 2.8.2 -> 2.8.3
Date: Sat, 19 Sep 2026 13:32:53 +0000
Message-ID: <564923.patch.3409da567d25@nixpkgs.nixlore.dev>
In-Reply-To: <564923@nixpkgs.nixlore.dev>
References: <564923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564923/commits/3409da567d25c2fe012a3c6b5b004c92e1279fd1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/emmett-framework/granian/releases/tag/v2.8.3
---
 .../python-modules/granian/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index c6e455ebff6c..0ad6c38ca99b 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "granian";
-  version = "2.8.2";
+  version = "2.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emmett-framework";
     repo = "granian";
     tag = "v${version}";
-    hash = "sha256-VFU9X3LY9KyZfDg0GE7mc+yIi+mb97GbijAebJkAbqM=";
+    hash = "sha256-tTxP6nwftaf2LTfhYjXmZAOMMTBvEJ17dc72ZAggwMw=";
   };
 
   # Granian forces a custom allocator for all the things it runs,
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "granian";
     inherit version src;
-    hash = "sha256-gZ68R84U4s63z1auQIO/id2gPf03qfNyp+6rg3CEV6g=";
+    hash = "sha256-svx71ncZVVUO99SnzWY1/PYzsWAIEz29lj0nyDryxbc=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -87,6 +87,15 @@ buildPythonPackage rec {
     # SSLCertVerificationError: certificate verify failed: certificate has expired
     "test_asgi_ws_scope"
     "test_rsgi_ws_scope"
+
+    # Connection refused
+    "test_asgi"
+    "test_rsgi"
+    "test_wsgi"
+    "test_https"
+
+    # No such file or directory: 'granian.sock'
+    "test_uds_default_file_permission"
   ];
 
   # This is a measure of last resort. Granian tests fully lock up
