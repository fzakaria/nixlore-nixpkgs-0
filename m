From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-proxy: fix build
Date: Mon, 09 Nov 2026 23:51:20 +0000
Message-ID: <585783.patch.ec30881c6281@nixpkgs.nixlore.dev>
In-Reply-To: <585783@nixpkgs.nixlore.dev>
References: <585783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585783/commits/ec30881c62817d2a2381a848225fbecc5d07e1d4
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* change to rust build process require manually specifying
  system versions of dependencies

Related: #537108
---
 pkgs/by-name/st/stalwart-proxy/package.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-proxy/package.nix b/pkgs/by-name/st/stalwart-proxy/package.nix
index a2f47b12aef6..400e79e502d2 100644
--- a/pkgs/by-name/st/stalwart-proxy/package.nix
+++ b/pkgs/by-name/st/stalwart-proxy/package.nix
@@ -1,21 +1,37 @@
 {
   lib,
-  cacert,
   fetchFromGitHub,
   rustPlatform,
+
+  aws-lc,
+  cacert,
+  pkg-config,
+  sqlite,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proxy";
   version = "1.0.5";
+
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "proxy";
     tag = "v${finalAttrs.version}";
     hash = "sha256-BpScQFek0T+lHjjtfXyOZDOVfEWOGpLwSkPVtljzqMc=";
   };
+  cargoHash = "sha256-UTTGTxzi0y1T3+SnSNrKRCus0lnoODCtN5qRknZJ1HE=";
+
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
-  cargoHash = "sha256-UTTGTxzi0y1T3+SnSNrKRCus0lnoODCtN5qRknZJ1HE=";
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
+
   # `Result::unwrap()` on an `Err` value: Tls("platform verifier: unexpected error: No CA certificates were loaded from the system")
   nativeCheckInputs = [
     cacert
@@ -26,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "tests::sql_store::sql_store_resolves_and_misses"
     "tests::sql_store::sql_store_upsert_and_remove"
   ] (test: "--skip=${test}");
+
   meta = {
     description = "Multi-protocol e-mail migration proxy";
     longDescription = ''
