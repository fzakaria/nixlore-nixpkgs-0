From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fwupd: rm superfluous meson feature enable flags
Date: Sun, 31 May 2026 15:17:58 +0000
Message-ID: <526390.patch.8a890bf9b16c@nixpkgs.nixlore.dev>
In-Reply-To: <526390@nixpkgs.nixlore.dev>
References: <526390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526390/commits/8a890bf9b16cfa444b54367e04719ec7c2d2fff5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because stdenv instructs meson to enable all features automatically,
it's redundant to have any lib.mesonEnable that just sets a literal
true. Keeping the `supported_build` feature flag to explicitly convey
the intention behind it.

(cherry picked from commit 6fe767482459784ff84968092eb7b678edcce098)
---
 pkgs/by-name/fw/fwupd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 1828d32f54cb..8612011cc8cc 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -239,7 +239,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    (lib.mesonEnable "docs" true)
     # We are building the official releases.
     (lib.mesonEnable "supported_build" true)
     (lib.mesonOption "systemd_root_prefix" "${placeholder "out"}")
@@ -248,7 +247,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--sysconfdir=/etc"
     (lib.mesonOption "sysconfdir_install" "${placeholder "out"}/etc")
     (lib.mesonOption "efi_os_dir" "nixos")
-    (lib.mesonEnable "plugin_modem_manager" true)
     # HSI is auto-disabled on non-x86 upstream; auto_features=enabled overrides
     # that, breaking the fwupdtool installed test which expects rc=1 on non-x86.
     (lib.mesonEnable "hsi" isx86)
