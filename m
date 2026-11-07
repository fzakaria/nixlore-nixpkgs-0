From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: use system libgit2, sqlite, and zstd
Date: Sat, 07 Nov 2026 00:56:01 +0000
Message-ID: <584226.patch.78087bde6f80@nixpkgs.nixlore.dev>
In-Reply-To: <584226@nixpkgs.nixlore.dev>
References: <584226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584226/commits/78087bde6f80cd1e37563a14a2eea7cecdcca41f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including libgit2, sqlite,
and zstd. this fixes the build on current staging-next.

https://hydra.nixos.org/build/351747446
---
 pkgs/by-name/we/wezterm/headless.nix |  8 +++++++-
 pkgs/by-name/we/wezterm/package.nix  | 16 ++++++++--------
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/headless.nix b/pkgs/by-name/we/wezterm/headless.nix
index 96d0f6fcaf46..ff7dc9a0ce5f 100644
--- a/pkgs/by-name/we/wezterm/headless.nix
+++ b/pkgs/by-name/we/wezterm/headless.nix
@@ -1,8 +1,10 @@
 {
+  libgit2,
   openssl,
   pkg-config,
   rustPlatform,
   wezterm,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage {
@@ -17,7 +19,11 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    openssl
+    zstd
+  ];
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 51d6afe16d1e..775ff5057a74 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   fontconfig,
   installShellFiles,
+  callPackage,
+  libgit2,
   libGL,
   libx11,
   libxcb,
@@ -16,6 +18,7 @@
   python3,
   runCommand,
   rustPlatform,
+  sqlite,
   vulkan-loader,
   wayland,
   wezterm,
@@ -24,6 +27,7 @@
   libxcb-keysyms,
   libxcb-wm,
   zlib,
+  zstd,
   rcodesign,
 }:
 
@@ -74,8 +78,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     fontconfig
+    libgit2
     openssl
+    sqlite
     zlib
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
@@ -136,14 +143,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     # the headless variant is useful when deploying wezterm's mux server on remote severs
-    headless = import ./headless.nix {
-      inherit
-        openssl
-        pkg-config
-        rustPlatform
-        wezterm
-        ;
-    };
+    headless = callPackage ./headless.nix { };
 
     terminfo =
       runCommand "wezterm-terminfo"
