From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readest: 0.9.98 -> 0.9.99
Date: Sat, 07 Feb 2026 17:06:00 +0000
Message-ID: <488012.patch.4e1405a866df@nixpkgs.nixlore.dev>
In-Reply-To: <488012@nixpkgs.nixlore.dev>
References: <488012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488012/commits/4e1405a866dfdc8e91af49b22d181f42e047a752
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/readest/readest/releases/tag/v0.9.99
Diff: https://github.com/readest/readest/compare/v0.9.98...v0.9.99
---
 pkgs/by-name/re/readest/package.nix | 32 +++++++++++++++++------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 5965c9d4bc89..49fad64f67e9 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -1,6 +1,6 @@
 {
   rustPlatform,
-  pnpm_9,
+  pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
   cargo-tauri,
@@ -18,38 +18,41 @@
   moreutils,
   jq,
   gst_all_1,
+
+  # NOTE: this is enabled by default for better compatibility, but it may slow
+  # down performance.
+  withNvidiaFix ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "readest";
-  version = "0.9.98";
+  version = "0.9.99";
 
   src = fetchFromGitHub {
     owner = "readest";
     repo = "readest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qhV2ZEMcnn+0IePaIIvTcCYGCdLAUhtC0GEQAuXWUC8=";
+    hash = "sha256-Fcil35siaGrooW8+R2WrZaR5qHPJXIYOU/Au1YKlb2M=";
     fetchSubmodules = true;
   };
 
   postUnpack = ''
-    # pnpm.configHook has to write to ../.., as our sourceRoot is set to apps/readest-app
+    # pnpm.configHook has to write to ../.., as our sourceRoot is set to
+    # apps/readest-app
     chmod -R +w .
   '';
 
   sourceRoot = "${finalAttrs.src.name}/apps/readest-app";
 
+  pnpmRoot = "../..";
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_9;
-    fetcherVersion = 1;
-    hash = "sha256-3eYWN5ZZByOO2UFJ7X4PdBr/fNtnBmhrzx4J9IFxiNw=";
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-/bzjOdpvuPLBMvX/q1WaO3lFg5/jLz5Ypr5OojssXUI=";
   };
 
-  pnpmRoot = "../..";
-
-  cargoHash = "sha256-qYBHYjwfGkKmGXN8caamZ6/XGtnxe+lmy6dIpdMwS/I=";
-
   cargoRoot = "../..";
+  cargoHash = "sha256-qYBHYjwfGkKmGXN8caamZ6/XGtnxe+lmy6dIpdMwS/I=";
 
   buildAndTestSubdir = "src-tauri";
 
@@ -67,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargo-tauri.hook
     nodejs
     pnpmConfigHook
-    pnpm_9
+    pnpm_10
     pkg-config
     wrapGAppsHook3
     autoPatchelfHook
@@ -92,7 +95,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pnpm setup-vendors
   '';
 
-  preFixup = ''
+  preFixup = lib.optionalString withNvidiaFix ''
+    # fix Nvidia issues with Tauri
+    # https://github.com/tauri-apps/tauri/issues/9394
+    # https://github.com/tauri-apps/tauri/issues/9304
     gappsWrapperArgs+=(
       --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1
     )
