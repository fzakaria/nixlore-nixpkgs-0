From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fontfinder: drop
Date: Sat, 07 Feb 2026 12:36:11 +0000
Message-ID: <487943.patch.106542e96e07@nixpkgs.nixlore.dev>
In-Reply-To: <487943@nixpkgs.nixlore.dev>
References: <487943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487943/commits/106542e96e07b200562013f122bfa8d88101c8b7
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontfinder/package.nix | 59 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/fo/fontfinder/package.nix

diff --git a/pkgs/by-name/fo/fontfinder/package.nix b/pkgs/by-name/fo/fontfinder/package.nix
deleted file mode 100644
index e510bb3232d8..000000000000
--- a/pkgs/by-name/fo/fontfinder/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cargo,
-  pkg-config,
-  rustPlatform,
-  rustc,
-  wrapGAppsHook3,
-  gdk-pixbuf,
-  gtk3,
-  libsoup_3,
-  webkitgtk_4_1,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fontfinder";
-  version = "2.1.0";
-
-  src = fetchFromGitHub {
-    owner = "mmstick";
-    repo = "fontfinder";
-    rev = version;
-    hash = "sha256-C4KqEdqToVnPXFPWvNkl/md9L2W4NxRd5jvZ4E7CtfA=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-g6PRGHrkHA0JTekKaQs+8mtyOCj99m0zPbgP8AnP7GU=";
-  };
-
-  nativeBuildInputs = [
-    cargo
-    pkg-config
-    rustPlatform.cargoSetupHook
-    rustc
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    gtk3
-    libsoup_3
-    webkitgtk_4_1
-  ];
-
-  makeFlags = [
-    "prefix=$(out)"
-  ];
-
-  meta = {
-    description = "GTK application for browsing and installing fonts from Google's font archive";
-    homepage = "https://github.com/mmstick/fontfinder";
-    changelog = "https://github.com/mmstick/fontfinder/releases/tag/${src.rev}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "fontfinder-gtk";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e83e5deaa834..5490384179c5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -722,6 +722,7 @@ mapAliases {
   fontcursormisc = font-cursor-misc; # Added 2026-01-19
   fontdaewoomisc = font-daewoo-misc; # Added 2026-01-19
   fontdecmisc = font-dec-misc; # Added 2026-01-19
+  fontfinder = throw "'fontfinder' has been remved as it has been unmaintained upstream since April 2023"; # Added 2026-02-07
   fontibmtype1 = font-ibm-type1; # Added 2026-01-19
   fontisasmisc = font-isas-misc; # Added 2026-01-19
   fontjismisc = font-jis-misc; # Added 2026-01-19
