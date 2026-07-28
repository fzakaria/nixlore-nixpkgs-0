From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyena: drop
Date: Tue, 28 Jul 2026 13:40:25 +0000
Message-ID: <546696.patch.da50cfbb4ecb@nixpkgs.nixlore.dev>
In-Reply-To: <546696@nixpkgs.nixlore.dev>
References: <546696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546696/commits/da50cfbb4ecbed0fb3edf254f49f52562384cb29
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyena/package.nix | 50 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/hy/hyena/package.nix

diff --git a/pkgs/by-name/hy/hyena/package.nix b/pkgs/by-name/hy/hyena/package.nix
deleted file mode 100644
index 8e40c2d8815d..000000000000
--- a/pkgs/by-name/hy/hyena/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  mono,
-  gtk-sharp-2_0,
-  monoDLLFixer,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hyena";
-  version = "0.5";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/hyena/${lib.versions.majorMinor finalAttrs.version}/hyena-${finalAttrs.version}.tar.bz2";
-    sha256 = "eb7154a42b6529bb9746c39272719f3168d6363ed4bad305a916ed7d90bc8de9";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    mono
-    gtk-sharp-2_0
-  ];
-
-  postPatch = ''
-    patchShebangs build/dll-map-makefile-verifier
-    patchShebangs build/private-icon-theme-installer
-    substituteInPlace configure --replace lib/mono/2.0/ lib/mono/2.0-api/
-    find -name Makefile.in | xargs -n 1 -d '\n' sed -e 's/^dnl/#/' -i
-  '';
-
-  dontStrip = true;
-
-  inherit monoDLLFixer;
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/Archive/hyena";
-    description = "C# library which contains a hodge-podge of random stuff";
-    longDescription = ''
-      Hyena is a C# library used to make awesome applications. It contains a lot of random things,
-      including useful data structures, a Sqlite-based db layer, cool widgets, a JSON library,
-      a smart job/task scheduler, a user-query/search parser, and much more. It's particularly
-      useful for Gtk# applications, though only the Hyena.Gui assembly requires Gtk#.
-    '';
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ obadz ];
-    license = lib.licenses.mit;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0907c097a256..ff1955159be6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1063,6 +1063,7 @@ mapAliases {
   hubicfuse = throw "'hubicfuse' has been removed as the hubic service was discontinued and the project is unmaintained upstream"; # Added 2026-05-08
   hydra_unstable = throw "'hydra_unstable' has been renamed to/replaced by 'hydra'"; # Converted to throw 2025-10-27
   hydraAntLogger = warnAlias "'hydraAntLogger' has been renamed to 'hydra-ant-logger'" hydra-ant-logger; # Added 2026-02-08
+  hyena = throw "'hyena' has been removed, as it is archived upstream and relies on gtk2"; # Added 2026-07-28
   hyprfreeze = warnAlias "'hyprfreeze' has been renamed to 'wl-freeze'" wl-freeze; # Added 2026-04-10
   hyprmagnifier = throw "'hyprmagnifier' has been removed as it was unmaintained, consider using 'hyprmag' instead"; # Added 2026-07-22
   hyprpanel = throw "'hyprpanel' has been archived, consider using 'wayle' instead"; # Added 2026-07-21
