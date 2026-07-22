From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/67] solarc-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:54 +0000
Message-ID: <544598.patch.dab587959756@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/dab5879597564d357b72bd149f15276a53b6044b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/so/solarc-gtk-theme/package.nix | 46 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/so/solarc-gtk-theme/package.nix

diff --git a/pkgs/by-name/so/solarc-gtk-theme/package.nix b/pkgs/by-name/so/solarc-gtk-theme/package.nix
deleted file mode 100644
index 3062aedc3d0e..000000000000
--- a/pkgs/by-name/so/solarc-gtk-theme/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  pkg-config,
-  gtk-engine-murrine,
-  gtk3,
-}:
-
-stdenv.mkDerivation {
-  pname = "solarc-gtk-theme";
-  version = "1.0.2";
-
-  src = fetchFromGitHub {
-    owner = "schemar";
-    repo = "solarc-theme";
-    rev = "d1eb117325b8e5085ecaf78df2eb2413423fc643";
-    sha256 = "005b66whyxba3403yzykpnlkz0q4m154pxpb4jzcny3fggy9r70s";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    pkg-config
-    gtk3
-  ];
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-    gtk3
-  ];
-
-  buildPhase = ''
-    ./autogen.sh --prefix=$out
-  '';
-
-  meta = {
-    description = "Solarized version of the Arc theme";
-    homepage = "https://github.com/schemar/solarc-theme";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2627a555bfa1..ed44f917722a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2185,6 +2185,7 @@ mapAliases {
   snort2 = throw "snort2 has been removed as it is deprecated and unmaintained by upstream. Consider using snort (snort3) package instead."; # 2025-05-21
   snowblind = throw "'snowblind' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   snowman = throw "snowman has been removed as it is unmaintained by upstream"; # 2025-10-12
+  solarc-gtk-theme = throw "'solarc-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   soldat-unstable = throw "'soldat-unstable' has been renamed to/replaced by 'opensoldat'"; # Converted to throw 2025-10-27
   somatic-sniper = throw "somatic-sniper has been removed as it was archived in 2020 and fails to build."; # Added 2025-10-14
   sonusmix = throw "'sonusmix' has been removed due to lack of maintenance"; # Added 2025-08-27
