From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] nitrogen: drop
Date: Sun, 09 Aug 2026 15:06:55 +0000
Message-ID: <550819.patch.8ee2cc9d58c4@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/8ee2cc9d58c4f6383262e8a84b7c2278a3020190
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the deprecated gtk2 via gtkmm2.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/ni/nitrogen/package.nix | 44 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nitrogen/package.nix

diff --git a/pkgs/by-name/ni/nitrogen/package.nix b/pkgs/by-name/ni/nitrogen/package.nix
deleted file mode 100644
index 06d5565d099b..000000000000
--- a/pkgs/by-name/ni/nitrogen/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  glib,
-  gtkmm2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nitrogen";
-  version = "1.6.1";
-
-  src = fetchurl {
-    url = "http://projects.l3ib.org/nitrogen/files/nitrogen-${finalAttrs.version}.tar.gz";
-    sha256 = "0zc3fl1mbhq0iyndy4ysmy8vv5c7xwf54rbgamzfhfvsgdq160pl";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    glib
-    gtkmm2
-  ];
-
-  patchPhase = ''
-    patchShebangs data/icon-theme-installer
-  '';
-
-  meta = {
-    description = "Wallpaper browser and setter for X11";
-    longDescription = ''
-      nitrogen is a lightweight utility that can set the root background on X11.
-      It operates independently of any desktop environment, and supports
-      multi-head with Xinerama. Wallpapers are browsable with a convenient GUI,
-      and settings are stored in a human-readable config file.
-    '';
-    homepage = "https://github.com/l3ib/nitrogen";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.auntie ];
-    mainProgram = "nitrogen";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b55b632e60e5..ff7e34064594 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1765,6 +1765,7 @@ mapAliases {
   nim_2_2 = throw "'nim_2_2' has been upgraded and removed, please use 'nim'"; # Added 2026-03-06
   nimbo = throw "'nimbo' has been removed due to being archived upstream."; # Added 2026-01-18
   nip2 = throw "'nip2' has been removed due to lack of maintenance and relying on gtk2.";
+  nitrogen = throw "'nitrogen' has been removed as it depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   nitrokey-fido2-firmware = throw "'nitrokey-fido2-firmware' has been removed as it was broken and unmaintained upstream since 2022"; # Added 2026-03-23
   nix-direnv-flakes = throw "'nix-direnv-flakes' has been renamed to/replaced by 'nix-direnv'"; # Converted to throw 2025-10-27
   nix-ld-rs = throw "'nix-ld-rs' has been renamed to/replaced by 'nix-ld'"; # Converted to throw 2025-10-27
