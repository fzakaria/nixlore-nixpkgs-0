From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak: set sysconfdir
Date: Mon, 20 Oct 2025 07:15:53 +0000
Message-ID: <453757.patch.2179b94a8d3c@nixpkgs.nixlore.dev>
In-Reply-To: <453757@nixpkgs.nixlore.dev>
References: <453757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453757/commits/2179b94a8d3c26f40efc9b75ed66bffe7c678a5d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, flatpak looks for configuration files inside the Nix store:

	$ flatpak list --installation=test -v
	F: No installations directory in /nix/store/gb76s3h00k2r95snjdxs3840sn3ab22f-flatpak-1.16.1/etc/flatpak/installations.d. Skipping
	error: Could not find installation test

This was previously fixed in 01189fb83231 ("flatpak: fix config
location") but lost in the conversion to Meson in
ae96b319207d ("flatpak: 1.14.10 -> 1.16.0").

(cherry picked from commit 8d747abaec96d58c3bdbaef4c6be69c445dd2efa)
---
 pkgs/by-name/fl/flatpak/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 6412d8166338..73ab3651c4c3 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -228,6 +228,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "system_dbus_proxy" (lib.getExe xdg-dbus-proxy))
     (lib.mesonOption "system_fusermount" "/run/wrappers/bin/fusermount3")
     (lib.mesonOption "system_install_dir" "/var/lib/flatpak")
+    (lib.mesonOption "sysconfdir" "/etc")
   ];
 
   nativeCheckInputs = [
