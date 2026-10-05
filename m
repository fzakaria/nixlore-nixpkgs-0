From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marmite: 0.3.0 -> 0.4.2
Date: Mon, 05 Oct 2026 14:25:51 +0000
Message-ID: <570534.patch.782ec629c1c8@nixpkgs.nixlore.dev>
In-Reply-To: <570534@nixpkgs.nixlore.dev>
References: <570534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570534/commits/782ec629c1c82ca2112020155319ebd31df0bbc7
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor to use `finalAttrs` pattern
Added `versionCheckHook`, `nix-update-script`, `meta.changelog`
---
 pkgs/by-name/ma/marmite/package.nix | 37 ++++++++++++++---------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ma/marmite/package.nix b/pkgs/by-name/ma/marmite/package.nix
index 4cbdb2463861..a9a7677bc31f 100644
--- a/pkgs/by-name/ma/marmite/package.nix
+++ b/pkgs/by-name/ma/marmite/package.nix
@@ -2,42 +2,41 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  pkg-config,
-  oniguruma,
-  stdenv,
-  darwin,
+  nix-update-script,
+  versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "marmite";
-  version = "0.3.0";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "rochacbruno";
     repo = "marmite";
-    tag = version;
-    hash = "sha256-Q07xA/TYI2O+8C0/3cTpZx0bt47lS+ilhxck18hzzCw=";
+    tag = finalAttrs.version;
+    hash = "sha256-5oTwSsE5h5BmMh4Msx3qrre+vMLTxuZrTX42DsXuDr0=";
   };
 
-  cargoHash = "sha256-yWl8AWond03tT1CsyCrX72AX5ysow6jPgEtFonpLSyc=";
+  cargoHash = "sha256-/X3aGWL+YAJNeVyztl059RGUmfzlxO31HSOnG7SH/VU=";
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  # buildRustPackage sets RUST_LOG="" by default, which suppresses marmite's warn! output.
+  # These tests assert on that stderr output and would fail otherwise:
+  #   test_check_internal_links_warns_on_broken
+  #   test_check_media_links_warns_on_broken
+  #   test_static_drift_warning_for_core_files
+  logLevel = "marmite=warn";
 
-  buildInputs = [
-    oniguruma
-  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
-  env = {
-    RUSTONIG_SYSTEM_LIBONIG = true;
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Static Site Generator for Blogs";
     homepage = "https://github.com/rochacbruno/marmite";
+    changelog = "https://github.com/rochacbruno/marmite/releases/tag/${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ matthewcroughan ];
     mainProgram = "marmite";
   };
-}
+})
