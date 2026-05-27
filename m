From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: move EFI app location in /run
Date: Wed, 27 May 2026 09:37:07 +0000
Message-ID: <524756.patch.7282246b0fc3@nixpkgs.nixlore.dev>
In-Reply-To: <524756@nixpkgs.nixlore.dev>
References: <524756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524756/commits/7282246b0fc360200de34ad6e34b1774ced7458c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces a breaking change where the default location for EFI
apps are now in /run/fwupd-efi.

This is not breaking for lanzaboote users who already had the
environment variable setting but this setting was removed in
https://github.com/fwupd/fwupd/pull/9846.

Ref: https://github.com/fwupd/fwupd/issues/10202
Change-Id: Ie058ece7d284cbce960fdf0ce14a151f1cf269ca
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 .../0004-Get-the-efi-app-from-fwupd-efi.patch | 22 -------------------
 pkgs/by-name/fw/fwupd/package.nix             | 11 +++++++---
 2 files changed, 8 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/fw/fwupd/0004-Get-the-efi-app-from-fwupd-efi.patch

diff --git a/pkgs/by-name/fw/fwupd/0004-Get-the-efi-app-from-fwupd-efi.patch b/pkgs/by-name/fw/fwupd/0004-Get-the-efi-app-from-fwupd-efi.patch
deleted file mode 100644
index 7394273ebfed..000000000000
--- a/pkgs/by-name/fw/fwupd/0004-Get-the-efi-app-from-fwupd-efi.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: r-vdp <ramses@well-founded.dev>
-Date: Mon, 28 Oct 2024 12:08:49 +0100
-Subject: [PATCH] Get the efi app from fwupd-efi
-
----
- meson.build | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/meson.build b/meson.build
-index f1f51e841..aaefe55d9 100644
---- a/meson.build
-+++ b/meson.build
-@@ -646,7 +646,7 @@ endif
- 
- # EFI
- if build_standalone
--  efi_app_location = join_paths(libexecdir, 'fwupd', 'efi')
-+  efi_app_location = join_paths(dependency('fwupd-efi').get_variable(pkgconfig: 'prefix'), 'libexec', 'fwupd', 'efi')
-   conf.set_quoted('EFI_APP_LOCATION', efi_app_location)
- endif
- 
diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 9e679f45d6d2..fc4304e49732 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -166,9 +166,6 @@ stdenv.mkDerivation (finalAttrs: {
     # NixOS module for fwupd will take take care of copying the files appropriately.
     ./0003-Add-option-for-installation-sysconfdir.patch
 
-    # EFI capsule is located in fwupd-efi now.
-    ./0004-Get-the-efi-app-from-fwupd-efi.patch
-
     # FIXME: remove patches that fix CI on aarch64 after next release
     (fetchpatch {
       url = "https://github.com/fwupd/fwupd/commit/b3d721360faa4de7dd6960d8f9f8f13aa310715f.patch";
@@ -194,6 +191,13 @@ stdenv.mkDerivation (finalAttrs: {
   + ''
     substituteInPlace plugins/redfish/meson.build \
       --replace-fail "get_option('tests')" "false"
+
+    # https://github.com/fwupd/fwupd/issues/10202
+    # This moves EFI app locations in `/run/fwupd-efi` required for lanzaboote
+    # (or any other solution) workflows to sign bootables.
+    # This cannot be implemented as a simple meson override.
+    substituteInPlace meson.build \
+      --replace-fail "efi_app_location = join_paths(libexecdir, 'fwupd', 'efi')" "efi_app_location = '/run/fwupd-efi'"
   '';
 
   strictDeps = true;
@@ -261,6 +265,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--localstatedir=/var"
     "--sysconfdir=/etc"
     (lib.mesonOption "sysconfdir_install" "${placeholder "out"}/etc")
+
     (lib.mesonOption "efi_os_dir" "nixos")
     (lib.mesonEnable "plugin_modem_manager" true)
     # HSI is auto-disabled on non-x86 upstream; auto_features=enabled overrides
