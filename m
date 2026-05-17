From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-phosh: 0.49.0 -> 0.55.0
Date: Sun, 17 May 2026 18:03:24 +0000
Message-ID: <521323.patch.e722cde4dc57@nixpkgs.nixlore.dev>
In-Reply-To: <521323@nixpkgs.nixlore.dev>
References: <521323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521323/commits/e722cde4dc575f691d9242370a99df2550efdf8d
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream migrated
from <https://gitlab.gnome.org/guidog/xdg-desktop-portal-phosh>
to <https://gitlab.gnome.org/World/Phosh/xdg-desktop-portal-phosh>
---
 .../cargo_lock_deps_version.patch             | 30 ----------------
 .../xd/xdg-desktop-portal-phosh/package.nix   | 34 ++++++++++---------
 2 files changed, 18 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/xd/xdg-desktop-portal-phosh/cargo_lock_deps_version.patch

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-phosh/cargo_lock_deps_version.patch b/pkgs/by-name/xd/xdg-desktop-portal-phosh/cargo_lock_deps_version.patch
deleted file mode 100644
index 881a22dbcf82..000000000000
--- a/pkgs/by-name/xd/xdg-desktop-portal-phosh/cargo_lock_deps_version.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/subprojects/pfs/Cargo.lock b/subprojects/pfs/Cargo.lock
-index efe74be..9b5f48e 100644
---- a/subprojects/pfs/Cargo.lock
-+++ b/subprojects/pfs/Cargo.lock
-@@ -458,9 +458,9 @@ checksum = "bbd2bcb4c963f2ddae06a2efc7e9f3591312473c50c6685e1f298068316e66fe"
- 
- [[package]]
- name = "libadwaita"
--version = "0.7.1"
-+version = "0.7.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8611ee9fb85e7606c362b513afcaf5b59853f79e4d98caaaf581d99465014247"
-+checksum = "500135d29c16aabf67baafd3e7741d48e8b8978ca98bac39e589165c8dc78191"
- dependencies = [
-  "gdk4",
-  "gio",
-diff --git a/subprojects/pfs/Cargo.toml b/subprojects/pfs/Cargo.toml
-index ae3b519..6cf25dd 100644
---- a/subprojects/pfs/Cargo.toml
-+++ b/subprojects/pfs/Cargo.toml
-@@ -18,7 +18,7 @@ path = "src/examples/open/pfs_open.rs"
- 
- [dependencies]
- gettext-rs = { version = "0.7", features = ["gettext-system"] }
--glib-macros = "0.20.5"
-+glib-macros = "0.20.12"
- gtk = { version = "0.9", package = "gtk4", features = ["gnome_47"] }
- 
- [dependencies.adw]
-
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
index d417e6517488..dad0df845565 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
@@ -11,6 +11,8 @@
   rustc,
   desktop-file-utils,
   cargo,
+  docutils,
+  glib,
   rustPlatform,
   gettext,
 }:
@@ -18,27 +20,29 @@ let
   # Derived from subprojects/pfs.wrap
   pfs = fetchFromGitLab {
     domain = "gitlab.gnome.org";
-    owner = "guidog";
+    group = "World";
+    owner = "Phosh";
     repo = "pfs";
-    tag = "v0.0.4";
-    hash = "sha256-b0S/jNE03h26bGA76fb/qlyJ8/MifZeltTc16UX2h9w=";
+    tag = "v0.1.0";
+    hash = "sha256-u0Ac3DJ0FaawlRNQwPp6tVKJkUaFHH/r1T0QRa4bIaU=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-phosh";
-  version = "0.49.0";
+  version = "0.55.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
-    owner = "guidog";
+    group = "World";
+    owner = "Phosh";
     repo = "xdg-desktop-portal-phosh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VF+ZNUP5Y2xm2nlNN3QsLJh8yNRJH7d3k+kLJ+4eu9s=";
+    hash = "sha256-oHjBuQ9kD1RnBKSi+w3xxYBPrByzqsmKVOMIoHepoyQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-h+VQqtirReLIHlVByKSb6DpqR1FtCxSwQpjowHX1mcg=";
+    hash = "sha256-cPuyI0PtdbAgbZ3ZCTRIBcjNROVi0wCHSfST+kzJSd4=";
   };
 
   nativeBuildInputs = [
@@ -48,8 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     desktop-file-utils
     cargo
+    docutils
     rustPlatform.cargoSetupHook
     gettext
+    glib
   ];
 
   buildInputs = [
@@ -63,19 +69,15 @@ stdenv.mkDerivation (finalAttrs: {
   prePatch = ''
     cp -r ${pfs} subprojects/pfs
     chmod +w -R subprojects/pfs # Allow patches for subprojects to work
+    # xdg-desktop-portal-phosh's Cargo.lock closes over pfs and its dependencies,
+    # making pfs's own lockfile extraneous.
+    rm subprojects/pfs/Cargo.lock
   '';
 
-  patches = [
-    # Patch that fixes the issue with two Rust package versions.
-    # For reasons that I don't understand, rustPlatform.fetchCargoVendor seems to not fetch the version inside the Cargo.lock file.
-    # Like with libadwaita, fetchCargoVendor download the version 0.7.2 but in the lock file specified 0.7.1 and in the toml file specified 0.7.
-    ./cargo_lock_deps_version.patch
-  ];
-
   meta = {
     description = "A backend implementation for xdg-desktop-portal that is using GTK/GNOME/Phosh to provide interfaces that aren't provided by the GTK portal";
-    homepage = "https://gitlab.gnome.org/guidog/xdg-desktop-portal-phosh";
-    changelog = "https://gitlab.gnome.org/guidog/xdg-desktop-portal-phosh/-/blob/main/NEWS";
+    homepage = "https://gitlab.gnome.org/World/Phosh/xdg-desktop-portal-phosh";
+    changelog = "https://gitlab.gnome.org/World/Phosh/xdg-desktop-portal-phosh/-/blob/main/NEWS";
     maintainers = with lib.maintainers; [ armelclo ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Only;
