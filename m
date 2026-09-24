From: "Alberto Merino" <amerinor01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] source-meta-json-schema: 16.7.0 -> 16.12.0
Date: Thu, 24 Sep 2026 21:00:47 +0000
Message-ID: <566641.patch.b544439dee72@nixpkgs.nixlore.dev>
In-Reply-To: <566641@nixpkgs.nixlore.dev>
References: <566641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566641/commits/b544439dee72f2ef63a0d73199bd764a32f3aa04
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/source-meta-json-schema/package.nix    | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/source-meta-json-schema/package.nix b/pkgs/by-name/so/source-meta-json-schema/package.nix
index f37578f0a5fc..cb7148cfc2ca 100644
--- a/pkgs/by-name/so/source-meta-json-schema/package.nix
+++ b/pkgs/by-name/so/source-meta-json-schema/package.nix
@@ -3,23 +3,38 @@
   lib,
   fetchFromGitHub,
   cmake,
+  openssl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "source-meta-json-schema";
-  version = "16.7.0";
+  version = "16.12.0";
 
   src = fetchFromGitHub {
     owner = "sourcemeta";
     repo = "jsonschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mW3tVzXy/CY6xTdG3/xkVMB2Z8iT88ZOrG390mdUwbQ=";
+    hash = "sha256-79onN0W+QnoJW9aj8sS6kJUTliQuR/TK3DCnMBHcMsM=";
   };
 
   nativeBuildInputs = [
     cmake
   ];
 
+  buildInputs = [
+    openssl
+  ];
+
+  cmakeFlags = [
+    # Force use system OPENSSL instead of build (avoid compile the CryptoKit Swift shim on Darwin)
+    (lib.cmakeBool "SOURCEMETA_CORE_CRYPTO_USE_SYSTEM_OPENSSL" true)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Upstream tries to download a clang-tidy from PyPI during configure on Darwin
+    # This only affect on Darwin
+    (lib.cmakeBool "SOURCEMETA_CORE_CLANG_TIDY" false)
+  ];
+
   meta = {
     homepage = "https://github.com/sourcemeta/jsonschema";
     description = "CLI for working with JSON Schema. Covers formatting, linting, testing, bundling, and more for both local development and CI/CD pipelines ";
