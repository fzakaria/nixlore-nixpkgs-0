From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fwupd: only enable HSI on x86
Date: Fri, 27 Feb 2026 22:00:48 +0000
Message-ID: <494991.patch.8a8dd3e060fb@nixpkgs.nixlore.dev>
In-Reply-To: <494991@nixpkgs.nixlore.dev>
References: <494991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494991/commits/8a8dd3e060fb5104bc3934a27f5d31074a6479ce
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream auto-disables the `hsi` meson feature on non-x86 hosts, but
nixpkgs' meson setup hook passes `-Dauto_features=enabled` which
overrides that and force-enables it everywhere. With HSI compiled in,
`fwupdtool security` succeeds on aarch64 while the installed test
script expects it to fail on non-x86, so `fwupdtool.test` has been
broken on Hydra/aarch64-linux since fwupd 2.0.17.

Explicitly mirror upstream's auto behaviour so the installed tests
match their expectations again.
---
 pkgs/by-name/fw/fwupd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index bce7dd41db25..5c08854d67ab 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -263,6 +263,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "sysconfdir_install" "${placeholder "out"}/etc")
     (lib.mesonOption "efi_os_dir" "nixos")
     (lib.mesonEnable "plugin_modem_manager" true)
+    # HSI is auto-disabled on non-x86 upstream; auto_features=enabled overrides
+    # that, breaking the fwupdtool installed test which expects rc=1 on non-x86.
+    (lib.mesonEnable "hsi" isx86)
     (lib.mesonBool "vendor_metadata" true)
     (lib.mesonBool "plugin_uefi_capsule_splash" false)
     # TODO: what should this be?
