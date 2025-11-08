From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melmatcheq-lv2: drop
Date: Sat, 08 Nov 2025 17:51:30 +0000
Message-ID: <459822.patch.af1a4ab37f9b@nixpkgs.nixlore.dev>
In-Reply-To: <459822@nixpkgs.nixlore.dev>
References: <459822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459822/commits/af1a4ab37f9b80606c0ae4a8145dedbfffa4e26f
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package hasn't received any changes or bumps since it's
introduction in 2020.
Admittedly the repo also hasn't seen much changes or a release.

Now the build is failing for quite a while so dropping it seems
like the way to go.
---
 pkgs/by-name/me/melmatcheq-lv2/package.nix | 40 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/me/melmatcheq-lv2/package.nix

diff --git a/pkgs/by-name/me/melmatcheq-lv2/package.nix b/pkgs/by-name/me/melmatcheq-lv2/package.nix
deleted file mode 100644
index 6d2d3c991488..000000000000
--- a/pkgs/by-name/me/melmatcheq-lv2/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  xorg,
-  xorgproto,
-  cairo,
-  lv2,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "MelMatchEQ.lv2";
-  version = "0.1";
-
-  src = fetchFromGitHub {
-    owner = "brummer10";
-    repo = "MelMatchEQ.lv2";
-    rev = "v${version}";
-    sha256 = "1s805jgb9msxfq9047s7pxrngizb00w8sm4z94iii80ba65rd20x";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    xorg.libX11
-    xorgproto
-    cairo
-    lv2
-  ];
-
-  installFlags = [ "INSTALL_DIR=$(out)/lib/lv2" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/brummer10/MelMatchEQ.lv2";
-    description = "Profiling EQ using a 26 step Mel Frequency Band";
-    maintainers = with maintainers; [ magnetophon ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 61b6b6f12bdd..863028879c69 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1009,6 +1009,7 @@ mapAliases {
   mediastreamer = throw "'mediastreamer' has been moved to 'linphonePackages.mediastreamer2'"; # Added 2025-09-20
   mediastreamer-openh264 = throw "'mediastreamer-openh264' has been moved to 'linphonePackages.msopenh264'"; # Added 2025-09-20
   meilisearch_1_11 = throw "'meilisearch_1_11' has been removed, as it is no longer supported"; # Added 2025-10-03
+  melmatcheq-lv2 = throw "'melmatcheq-lv2' has been removed due to lack of maintenance"; # Added 2025-11-08
   melmatcheq.lv2 = melmatcheq-lv2; # Added 2025-09-27
   meshlab-unstable = throw "meshlab-unstable has been removed, as it was behind meshlab"; # Added 2025-09-21
   meteo = throw "'meteo' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
