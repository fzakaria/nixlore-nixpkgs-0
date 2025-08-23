From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cargo-tauri_1: cleanup dependencies
Date: Sat, 23 Aug 2025 07:09:57 +0000
Message-ID: <436099.patch.0eef7aabe3e3@nixpkgs.nixlore.dev>
In-Reply-To: <436099@nixpkgs.nixlore.dev>
References: <436099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436099/commits/0eef7aabe3e3313156050cee8ccddf4774154e0e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the {,webkit}gtk dependencies that aren't directly used by
the CLI, while explicitly declaring the some dependencies that
were previously being pulled in through {,webkit}gtk or just vendored by
crates

(cherry picked from commit 1f9e69f7535e03f12e103bf2a655681a9cca6955)
---
 pkgs/by-name/ca/cargo-tauri_1/package.nix | 26 ++++++++++++-----------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tauri_1/package.nix b/pkgs/by-name/ca/cargo-tauri_1/package.nix
index 9c82a73ca686..0facf494764b 100644
--- a/pkgs/by-name/ca/cargo-tauri_1/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri_1/package.nix
@@ -1,14 +1,13 @@
 {
   lib,
   stdenv,
-  rustPlatform,
+  bzip2,
   fetchFromGitHub,
-  cargo-tauri,
-  gtk3,
-  libsoup_2_4,
-  openssl,
   pkg-config,
-  webkitgtk_4_0,
+  rustPlatform,
+  xz,
+  zstd,
+  cargo-tauri,
 }:
 
 cargo-tauri.overrideAttrs (
@@ -39,13 +38,16 @@ cargo-tauri.overrideAttrs (
     nativeBuildInputs = oldAttrs.nativeBuildInputs or [ ] ++ [ pkg-config ];
 
     buildInputs = [
-      openssl
+      # Required by `zip` in `tauri-bundler`
+      bzip2
+      zstd
     ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      gtk3
-      libsoup_2_4
-      webkitgtk_4_0
-    ];
+    # Required by `rpm` in `tauri-bundler`
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ xz ];
+
+    env = {
+      ZSTD_SYS_USE_PKG_CONFIG = true;
+    };
 
     passthru = {
       inherit (oldAttrs.passthru) hook;
