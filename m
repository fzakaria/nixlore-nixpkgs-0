From: "FrdrCkII" <FrdrCKII@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sjmcl: fix 'longDescription' bug
Date: Sat, 14 Mar 2026 07:05:03 +0000
Message-ID: <499766.patch.461f6b3b831b@nixpkgs.nixlore.dev>
In-Reply-To: <499766@nixpkgs.nixlore.dev>
References: <499766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499766/commits/461f6b3b831b7bdc4ffb7d2cfa5f2534a2628c0a
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sj/sjmcl-unwrapped/package.nix | 11 ++++++-----
 pkgs/by-name/sj/sjmcl/package.nix           |  1 -
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
index 085c9e91b7cc..0baa1554d1cd 100644
--- a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
+++ b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   fetchNpmDeps,
@@ -44,19 +45,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
     npmHooks.npmConfigHook
     cargo-tauri.hook
-    wrapGAppsHook4
     pkg-config
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     openssl
+    glib-networking
+    webkitgtk_4_1
     cairo
     gdk-pixbuf
-    glib-networking
     gtk3
     libsoup_3
     pango
-    webkitgtk_4_1
   ];
 
   meta = {
diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
index 46cde3db3395..c6b4639bfa16 100644
--- a/pkgs/by-name/sj/sjmcl/package.nix
+++ b/pkgs/by-name/sj/sjmcl/package.nix
@@ -34,7 +34,6 @@ symlinkJoin {
   meta = {
     inherit (sjmcl'.meta)
       description
-      longDescription
       homepage
       changelog
       license
