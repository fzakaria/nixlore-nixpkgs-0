From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo_tauri_1: 1.8.1 -> 1.8.3, use libsoup_3 and webkitgtk_4_1
Date: Thu, 21 Aug 2025 08:39:39 +0000
Message-ID: <435516.patch.60807d026116@nixpkgs.nixlore.dev>
In-Reply-To: <435516@nixpkgs.nixlore.dev>
References: <435516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435516/commits/60807d026116e403e74a059f6252f3290c9dafd8
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri_1/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tauri_1/package.nix b/pkgs/by-name/ca/cargo-tauri_1/package.nix
index 453295d5fa78..44711117cc49 100644
--- a/pkgs/by-name/ca/cargo-tauri_1/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri_1/package.nix
@@ -6,20 +6,20 @@
   cargo-tauri,
   cargo-tauri_1,
   gtk3,
-  libsoup_2_4,
+  libsoup_3,
   openssl,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
 }:
 
 cargo-tauri.overrideAttrs (
   newAttrs: oldAttrs: {
-    version = "1.8.1";
+    version = "1.8.3";
 
     src = fetchFromGitHub {
       owner = "tauri-apps";
       repo = "tauri";
       rev = "tauri-v${newAttrs.version}";
-      hash = "sha256-z8dfiLghN6m95PLCMDgpBMNo+YEvvsGN9F101fAcVF4=";
+      hash = "sha256-2GRiMptdztii0+F566LTHFaIh4SuHdOcIFZbNI7WI8w=";
     };
 
     # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
@@ -33,7 +33,7 @@ cargo-tauri.overrideAttrs (
         src
         sourceRoot
         ;
-      hash = "sha256-t5sR02qC06H7A2vukwyZYKA2XMVUzJrgIOYuNSf42mE=";
+      hash = "sha256-AIcfR4ROj0MXh5Yj6z+bvqou7aOnyNugUw3Pr1vuErQ=";
     };
 
     buildInputs = [
@@ -41,8 +41,8 @@ cargo-tauri.overrideAttrs (
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       gtk3
-      libsoup_2_4
-      webkitgtk_4_0
+      libsoup_3
+      webkitgtk_4_1
     ];
 
     passthru = {
