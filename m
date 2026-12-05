From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taradino-shareware: drop
Date: Sat, 05 Dec 2026 08:33:10 +0000
Message-ID: <597845.patch.cb1dc2567fe5@nixpkgs.nixlore.dev>
In-Reply-To: <597845@nixpkgs.nixlore.dev>
References: <597845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597845/commits/cb1dc2567fe5376e92d12aedfdd5792f5084cd14
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the changelog,[^1] the latest version added the ability to run
both the shareware and regular version using the same executable.

[^1]: https://github.com/fabiangreffrath/taradino/releases/tag/20261129

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 .../by-name/ta/taradino-shareware/package.nix |  1 -
 pkgs/by-name/ta/taradino/package.nix          | 40 +++----------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 6 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/ta/taradino-shareware/package.nix

diff --git a/pkgs/by-name/ta/taradino-shareware/package.nix b/pkgs/by-name/ta/taradino-shareware/package.nix
deleted file mode 100644
index 357921a4c9ef..000000000000
--- a/pkgs/by-name/ta/taradino-shareware/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ taradino }: taradino.override { buildShareware = true; }
diff --git a/pkgs/by-name/ta/taradino/package.nix b/pkgs/by-name/ta/taradino/package.nix
index 7952b47c4ae2..61ee42ba3ae0 100644
--- a/pkgs/by-name/ta/taradino/package.nix
+++ b/pkgs/by-name/ta/taradino/package.nix
@@ -2,28 +2,14 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchzip,
   nix-update-script,
   ninja,
   cmake,
   SDL2,
   SDL2_mixer,
-  unzip,
-  buildShareware ? false,
-  withSharewareData ? buildShareware,
 }:
-assert withSharewareData -> buildShareware;
-
-let
-  datadir = "share/data/rott-shareware/";
-  sharewareData = fetchzip {
-    url = "http://icculus.org/rott/share/1rott13.zip";
-    hash = "sha256-l0pP+mNPAabGh7LZrwcB6KOhPRSycrZpAlPVTyDXc6Y=";
-    stripRoot = false;
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "taradino" + lib.optionalString buildShareware "-shareware";
+  pname = "taradino";
   version = "20261129";
 
   src = fetchFromGitHub {
@@ -34,40 +20,24 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     cmake
     ninja
-  ]
-  ++ lib.optionals withSharewareData [ unzip ];
+  ];
 
   buildInputs = [
     SDL2
     SDL2_mixer
   ];
 
-  cmakeFlags =
-    lib.optionals buildShareware [
-      (lib.cmakeBool "TARADINO_SHAREWARE" true)
-      (lib.cmakeFeature "TARADINO_SUFFIX" "shareware")
-    ]
-    ++ lib.optionals withSharewareData [
-      (lib.cmakeFeature "TARADINO_DATADIR" "${placeholder "out"}/${datadir}")
-    ];
-
-  postInstall = lib.optionalString withSharewareData ''
-    mkdir -p "$out/${datadir}"
-    unzip -d "$out/${datadir}" ${sharewareData}/ROTTSW13.SHR
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "SDL2 port of Rise of the Triad";
-    mainProgram = "taradino" + lib.optionalString buildShareware "-shareware";
+    mainProgram = "taradino";
     homepage = "https://github.com/fabiangreffrath/taradino";
-    license =
-      with lib.licenses;
-      [ gpl2Plus ] ++ lib.optionals withSharewareData [ unfreeRedistributable ];
+    license = with lib.licenses; [ gpl2Plus ];
     maintainers = with lib.maintainers; [ marcin-serwin ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d00132f793ca..714084d5fb76 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2737,6 +2737,7 @@ mapAliases {
   tamgamp.lv2 = tamgamp-lv2; # Added 2025-09-27
   taplo-cli = throw "'taplo-cli' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
   taplo-lsp = throw "'taplo-lsp' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
+  taradino-shareware = throw "'taradino-shareware' has been dropped because the regular 'taradino' executable now supports the shareware version as well. You need to provide your own shareware WAD now, e.g., from <http://icculus.org/rott/share/1rott13.zip>"; # Added 2026-12-05
   targetcli = throw "'targetcli' has been renamed to/replaced by 'targetcli-fb'"; # Converted to throw 2025-10-27
   targetPlatform = warnAlias "'targetPlatform' has been renamed to/replaced by 'stdenv.targetPlatform'" stdenv.targetPlatform; # Converted to warning 2025-10-28
   taro = throw "'taro' has been renamed to/replaced by 'taproot-assets'"; # Converted to throw 2025-10-27
