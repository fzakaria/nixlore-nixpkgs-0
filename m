From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libglycin{,-gtk4}: enable strictDeps
Date: Sat, 23 May 2026 23:51:21 +0000
Message-ID: <523487.patch.b0eee67a2112@nixpkgs.nixlore.dev>
In-Reply-To: <523487@nixpkgs.nixlore.dev>
References: <523487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523487/commits/b0eee67a21128b8ff9e392cc7d27ec941d8db4f1
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libglycin-gtk4/package.nix | 2 ++
 pkgs/by-name/li/libglycin/package.nix      | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libglycin-gtk4/package.nix b/pkgs/by-name/li/libglycin-gtk4/package.nix
index 74f5c269aed1..f5b46f1d68b3 100644
--- a/pkgs/by-name/li/libglycin-gtk4/package.nix
+++ b/pkgs/by-name/li/libglycin-gtk4/package.nix
@@ -91,6 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
 
+  strictDeps = true;
+
   meta = {
     description = "C-Bindings to convert glycin frames to GDK Textures";
     homepage = "https://gitlab.gnome.org/GNOME/glycin";
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index 23c14d269da7..9ee9bb5df921 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -106,6 +106,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
 
+  strictDeps = true;
+
   passthru = {
     updateScript =
       let
