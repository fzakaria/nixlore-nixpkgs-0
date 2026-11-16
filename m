From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ukmm: fix build with system libs
Date: Mon, 16 Nov 2026 02:53:35 +0000
Message-ID: <588859.patch.9f93c45487bf@nixpkgs.nixlore.dev>
In-Reply-To: <588859@nixpkgs.nixlore.dev>
References: <588859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588859/commits/9f93c45487bf49868d6537c96efc5e8c0d00db06
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uk/ukmm/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/uk/ukmm/package.nix b/pkgs/by-name/uk/ukmm/package.nix
index 16a6417e556d..265cfd6f99c8 100644
--- a/pkgs/by-name/uk/ukmm/package.nix
+++ b/pkgs/by-name/uk/ukmm/package.nix
@@ -9,6 +9,7 @@
   libglvnd,
   libxkbcommon,
   openssl,
+  zstd,
   makeDesktopItem,
   copyDesktopItems,
   nix-update-script,
@@ -38,6 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libglvnd
     libxkbcommon
     openssl
+    zstd
   ];
 
   # Force linking to libEGL, which is always dlopen()ed, and to
@@ -52,6 +54,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--pop-state"
   ];
 
+  # Force zarchive to dynamically link zstd
+  postPatch = ''
+    substituteInPlace ../ukmm-*-vendor/*/zarchive-*/build.rs \
+      --replace-fail cargo:rustc-link-lib=static=zstd cargo:rustc-link-lib=zstd
+  '';
+
   cargoTestFlags = [
     "--all"
   ];
