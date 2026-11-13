From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parseable: 2.5.10 -> 3.2.6
Date: Fri, 13 Nov 2026 09:56:42 +0000
Message-ID: <587586.patch.87df63c3028a@nixpkgs.nixlore.dev>
In-Reply-To: <587586@nixpkgs.nixlore.dev>
References: <587586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587586/commits/87df63c3028ad2e39cd293b31ed9edeaa23979dc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/parseablehq/parseable/compare/v2.5.10...v3.2.6

Changelog: https://github.com/parseablehq/parseable/releases/tag/v3.2.6
---
 pkgs/by-name/pa/parseable/package.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pa/parseable/package.nix b/pkgs/by-name/pa/parseable/package.nix
index e69eb7bdd8e1..144777056ce3 100644
--- a/pkgs/by-name/pa/parseable/package.nix
+++ b/pkgs/by-name/pa/parseable/package.nix
@@ -1,24 +1,26 @@
 {
   lib,
   stdenv,
-  rdkafka,
-  pkg-config,
   fetchFromGitHub,
-  rustPlatform,
   fetchzip,
-  versionCheckHook,
   nix-update-script,
+  pkg-config,
+  rdkafka,
+  rust-jemalloc-sys,
+  rustPlatform,
+  versionCheckHook,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "parseable";
-  version = "2.5.10";
+  version = "3.2.6";
 
   src = fetchFromGitHub {
     owner = "parseablehq";
     repo = "parseable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Asb6064TqvL9kNkWBMj4Z+1j1yIM+iBWsN+R5EuMOVA=";
+    hash = "sha256-1qNToYj15BOnQHaRtwWeTKAAgYYbQnjg4syQXot9buc=";
   };
 
   env.LOCAL_ASSETS_PATH = fetchzip {
@@ -26,15 +28,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-gWzfucetsJJSSjI9nGm7I8xLo0t1VKb4AertiEGuLWA=";
   };
 
-  cargoHash = "sha256-1K+EY8YkAjLiWfqUkgkqQOveXjHzraEV51zz3gwGMNs=";
+  cargoHash = "sha256-sseuT4uCqndav9n8nYjBoTym7ByE5cLC0tmjJjJuT6I=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ rdkafka ];
+  buildInputs = [
+    rust-jemalloc-sys
+    rdkafka
+    zstd
+  ];
 
   buildFeatures = [ "rdkafka/dynamic-linking" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
+
   doInstallCheck = true;
 
   # Disables tests that rely on hostnames.
@@ -46,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Disk less, cloud native database for logs, observability, security, and compliance";
-    homepage = "https://www.parseable.com";
+    homepage = "https://github.com/parseablehq/parseable";
     changelog = "https://github.com/parseablehq/parseable/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ ilyakooo0 ];
