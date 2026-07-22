From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/67] gruvbox-material-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:20 +0000
Message-ID: <544598.patch.73a4182e7b96@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/73a4182e7b967ac6bce90669c63933267c7c23db
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 .../gr/gruvbox-material-gtk-theme/package.nix | 38 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix

diff --git a/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix
deleted file mode 100644
index 1b76dc8743a2..000000000000
--- a/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  stdenvNoCC,
-  fetchFromGitHub,
-  gtk-engine-murrine,
-  lib,
-}:
-stdenvNoCC.mkDerivation {
-  pname = "gruvbox-material-gtk-theme";
-  version = "0-unstable-2024-08-09";
-
-  src = fetchFromGitHub {
-    owner = "TheGreatMcPain";
-    repo = "gruvbox-material-gtk";
-    rev = "808959bcfe8b9409b49a7f92052198f0882ae8bc";
-    hash = "sha256-NHjE/HI/BJyjrRfoH9gOKIU8HsUIBPV9vyvuW12D01M=";
-  };
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out/share/"{themes,icons}
-    for i in "icons" "themes"; do
-      cp -a "$i/"* "$out/share/$i"
-    done
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "GTK Theme based off of the Gruvbox Material colour palette";
-    homepage = "https://github.com/TheGreatMcPain/gruvbox-material-gtk";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.amadaluzia ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9011965e76ac..b6193842c2c4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1038,6 +1038,7 @@ mapAliases {
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
   grub4dos = throw "'grub4dos' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   gruvbox-gtk-theme = throw "'gruvbox-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
+  gruvbox-material-gtk-theme = throw "'gruvbox-material-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   gscrabble = throw "'gscrabble' has been removed, as it is unmaintained upstream, and broken in nixpkgs"; # Added 2026-01-03
   gsettings-qt = lomiri.gsettings-qt; # Added 2025-12-06
   gssdp = throw "'gssdp' (version 1.4) has been removed as it was unmaintained upstream and depended on libsoup 2.4. Consider using `gssdp_1_6` instead"; # Added 2026-06-07
