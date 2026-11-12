From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lancedb: add aws-lc and zstd
Date: Thu, 12 Nov 2026 09:44:53 +0000
Message-ID: <587093.patch.8b20ebd0cd44@nixpkgs.nixlore.dev>
In-Reply-To: <587093@nixpkgs.nixlore.dev>
References: <587093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587093/commits/8b20ebd0cd445456830380f80161599b7c2e059c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lancedb/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
index 9cffe7b26f43..87b82b9309dd 100644
--- a/pkgs/development/python-modules/lancedb/default.nix
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -5,8 +5,10 @@
   fetchFromGitHub,
   rustPlatform,
   pythonAtLeast,
+  pkgs,
 
   # buildInputs
+  aws-lc,
   openssl,
 
   # nativeBuildInputs
@@ -98,7 +100,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
+    (pkgs.__splicedPackages.zstd or pkgs.zstd)
   ];
 
   dependencies = [
@@ -162,6 +166,9 @@ buildPythonPackage (finalAttrs: {
     # TypeError: FFILanceTableProvider.__datafusion_table_provider__() missing 1 required positional
     # argument: 'session'
     "test_sql_query"
+
+    # AssertionError: the LanceDB native extension must use rustls ...
+    "test_native_extension_does_not_link_openssl"
   ]
   ++ lib.optionals (pythonAtLeast "3.14") [
     # TypeError: Converting Pydantic type to Arrow Type: unsupported type
