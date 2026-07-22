From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/67] ayu-theme-gtk: remove
Date: Wed, 22 Jul 2026 15:57:08 +0000
Message-ID: <544598.patch.7a3aa95b7bcf@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/7a3aa95b7bcf2958c05b51329d5daafd6d7e6547
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/ay/ayu-theme-gtk/package.nix | 69 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/ay/ayu-theme-gtk/package.nix

diff --git a/pkgs/by-name/ay/ayu-theme-gtk/package.nix b/pkgs/by-name/ay/ayu-theme-gtk/package.nix
deleted file mode 100644
index 1c940f891706..000000000000
--- a/pkgs/by-name/ay/ayu-theme-gtk/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  stdenv,
-  autoreconfHook,
-  fetchFromGitHub,
-  gnome-shell,
-  gnome-themes-extra,
-  gtk-engine-murrine,
-  gtk3,
-  inkscape,
-  lib,
-  optipng,
-  pkg-config,
-  sassc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ayu-theme-gtk";
-  version = "unstable-2017-05-12";
-
-  src = fetchFromGitHub {
-    owner = "dnordstrom";
-    repo = "ayu-theme";
-    rev = "cc6f3d3b72897c304e2f00afcaf51df863155e35";
-    sha256 = "sha256-1EhTfPhYl+4IootTCCE04y6V7nW1/eWdHarfF7/j1U0=";
-  };
-
-  postPatch = ''
-    ln -sn 3.20 common/gtk-3.0/3.24
-    ln -sn 3.18 common/gnome-shell/3.24
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gtk3
-    inkscape
-    optipng
-    pkg-config
-    sassc
-  ];
-
-  propagatedUserEnvPkgs = [
-    gnome-themes-extra
-    gtk-engine-murrine
-  ];
-
-  enableParallelBuilding = true;
-
-  preBuild = ''
-    # Shut up inkscape's warnings about creating profile directory
-    export HOME="$NIX_BUILD_ROOT"
-  '';
-
-  configureFlags = [
-    "--with-gnome-shell=${gnome-shell.version}"
-    "--disable-unity"
-  ];
-
-  postInstall = ''
-    install -Dm644 -t $out/share/doc/${pname} AUTHORS *.md
-  '';
-
-  meta = {
-    description = "Ayu colored GTK and Kvantum themes based on Arc";
-    homepage = "https://github.com/dnordstrom/ayu-theme/";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ lovesegfault ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 032fa63bd5b3..0505f7df3e68 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -374,6 +374,7 @@ mapAliases {
   aws-shell = throw "'aws-shell' has been removed because it is unmaintained upstream"; # Added 2026-01-18
   aws_mturk_clt = throw "'aws_mturk_clt' has been removed due to being unmaintained upstream. Use 'awscli' with 'mturk' subcommands instead."; # Added 2026-01-19
   axmldec = throw "'axmldec' has been removed as it was broken and unmaintained for 8 years"; # Added 2025-05-17
+  ayu-theme-gtk = throw "'ayu-theme-gtk' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   b43FirmwareCutter = warnAlias "'b43FirmwareCutter' has been renamed to 'b43-fwcutter'" b43-fwcutter; # Added 2026-02-08
   backlight-auto = throw "'backlight-auto' has been removed as it relies on Zig 0.12 which has been dropped."; # Added 2025-08-22
   badtouch = throw "'badtouch' has been renamed to/replaced by 'authoscope'"; # Converted to throw 2025-10-27
