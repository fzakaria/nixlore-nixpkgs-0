From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/67] amber-theme: remove
Date: Wed, 22 Jul 2026 15:57:02 +0000
Message-ID: <544598.patch.3355a9d2f5e1@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/3355a9d2f5e14ef8ee0f526cd078e3ba94c7c75e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/am/amber-theme/package.nix | 46 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/am/amber-theme/package.nix

diff --git a/pkgs/by-name/am/amber-theme/package.nix b/pkgs/by-name/am/amber-theme/package.nix
deleted file mode 100644
index 4627309ecc70..000000000000
--- a/pkgs/by-name/am/amber-theme/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  sassc,
-  gdk-pixbuf,
-  librsvg,
-  gtk_engines,
-  gtk-engine-murrine,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "amber-theme";
-  version = "3.38-1";
-
-  src = fetchFromGitHub {
-    owner = "lassekongo83";
-    repo = "amber-theme";
-    tag = "v${finalAttrs.version}";
-    sha256 = "sha256-OrdBeAD+gdIu6u8ESE9PtqYadSuJ8nx1Z8fB4D9y4W4=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    sassc
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    librsvg
-    gtk_engines
-  ];
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  meta = {
-    description = "GTK, gnome-shell and Xfce theme based on Ubuntu Ambiance";
-    homepage = "https://github.com/lassekongo83/amber-theme";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.romildo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c8167d675c2a..90080c45cbdb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -289,6 +289,7 @@ mapAliases {
   amazon-ecs-cli = throw "'amazon-ecs-cli' has been removed due to being unmaintained upstream"; # Added 2026-01-19
   amazon-qldb-shell = throw "'amazon-qldb-shell' has been removed due to being unmaintained upstream"; # Added 2025-07-30
   AMB-plugins = amb-plugins; # Added 2026-02-08
+  amber-theme = throw "'amber-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   amdvlk = throw "'amdvlk' has been removed since it was deprecated by AMD. Its replacement, RADV, is enabled by default."; # Added 2025-09-20
   ams-lv2 = throw "'ams-lv2' has been removed due to being archived upstream."; # Added 2025-10-26
   ananicy = throw "'ananicy' has been removed due to being archived upstream. Use ananicy-cpp instead."; # Added 2026-07-14
