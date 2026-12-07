From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent: drop GUI and build-only runtime dependencies from -nox
Date: Mon, 07 Dec 2026 09:21:37 +0000
Message-ID: <598671.patch.f64db332f62f@nixpkgs.nixlore.dev>
In-Reply-To: <598671@nixpkgs.nixlore.dev>
References: <598671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598671/commits/f64db332f62fae83b4a7c308a879ccbbed5aa06e
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/qb/qbittorrent/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
index a34478e25eb2..1b965c19946c 100644
--- a/pkgs/by-name/qb/qbittorrent/package.nix
+++ b/pkgs/by-name/qb/qbittorrent/package.nix
@@ -30,23 +30,27 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-43NoIGRffMymytIKMy1xnd4KY7vPf0BjmnTSXwBPtuY=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
-    wrapGAppsHook3
+    qt6.qttools
     qt6.wrapQtAppsHook
-  ];
+  ]
+  ++ lib.optionals guiSupport [ wrapGAppsHook3 ];
 
   buildInputs = [
     boost
     libtorrent-rasterbar
     openssl
     qt6.qtbase
-    qt6.qtsvg
-    qt6.qttools
     zlib
   ]
-  ++ lib.optionals guiSupport [ dbus ]
+  ++ lib.optionals guiSupport [
+    dbus
+    qt6.qtsvg
+  ]
   ++ lib.optionals (guiSupport && stdenv.hostPlatform.isLinux) [ qt6.qtwayland ]
   ++ lib.optionals trackerSearch [ python3 ];
 
@@ -76,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper $out/{Applications/$APP_NAME.app/Contents/MacOS,bin}/$APP_NAME
   '';
 
-  preFixup = ''
+  preFixup = lib.optionalString guiSupport ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
