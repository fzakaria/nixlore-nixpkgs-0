From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viceroy: 0.21.1 -> 0.22.0
Date: Wed, 28 Oct 2026 12:39:37 +0000
Message-ID: <580036.patch.26952b0b20f1@nixpkgs.nixlore.dev>
In-Reply-To: <580036@nixpkgs.nixlore.dev>
References: <580036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580036/commits/26952b0b20f136e1ad77d214a9d1c3b5654974dd
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastly/viceroy/compare/v0.21.1...v0.22.0
---
 pkgs/by-name/vi/viceroy/package.nix | 34 +++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vi/viceroy/package.nix b/pkgs/by-name/vi/viceroy/package.nix
index 33f334c66849..1b03847d66a8 100644
--- a/pkgs/by-name/vi/viceroy/package.nix
+++ b/pkgs/by-name/vi/viceroy/package.nix
@@ -1,14 +1,16 @@
 {
   lib,
+  rustc,
   rustPlatform,
   fetchFromGitHub,
+  symlinkJoin,
   pkg-config,
   zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "viceroy";
-  version = "0.21.1";
+  version = "0.22.0";
 
   __structuredAttrs = true;
 
@@ -16,19 +18,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "fastly";
     repo = "viceroy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vwoJ7PixrO68vUSo+u10wFdeD0TU2cISNWcNJ4qLTB8=";
+    hash = "sha256-OhYC0otFIuntokCfDjRlOKsiN5QUL/MdW/0thjDOWIQ=";
   };
 
-  cargoHash = "sha256-dkoKFEeM6DI6Iaypgexa18YjoLySnIX1YfUItySx1Q0=";
-
-  postPatch = ''
-    substituteInPlace src/lib.rs \
-      --replace-fail '#![cfg_attr(not(debug_assertions), deny(warnings))]' ""
-  '';
+  # build.rs compiles component adapter for wasm32-unknown-unknown from wasm_abi/adapter
+  # which is in a separate workspace with its own lockfile
+  cargoDeps = symlinkJoin {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-vendor";
+    paths = [
+      (rustPlatform.fetchCargoVendor {
+        inherit (finalAttrs) pname version src;
+        hash = "sha256-/vaaIdIHby1QGEAyTRJ2a8s06lXrq7YdJO9rNhH5mco=";
+      })
+      (rustPlatform.fetchCargoVendor {
+        pname = "${finalAttrs.pname}-adapter";
+        inherit (finalAttrs) version src;
+        sourceRoot = "${finalAttrs.src.name}/wasm_abi/adapter";
+        hash = "sha256-aUSdL/dGaWu/kCKdE+6VdzEE10bxRZhzINuPi13COS4=";
+      })
+    ];
+  };
 
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    rustc.llvmPackages.lld
+  ];
 
   buildInputs = [ zstd ];
 
