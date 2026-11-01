From: =?utf-8?q?W=C3=B6lfchen?= <w-lfchen@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: revert "fix internal PDF viewer on Electron 40"
Date: Sun, 01 Nov 2026 17:15:34 +0000
Message-ID: <581843.patch.2f317b30bed4@nixpkgs.nixlore.dev>
In-Reply-To: <581843@nixpkgs.nixlore.dev>
References: <581843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581843/commits/2f317b30bed442be0af5d997747020b87d6b5abc
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this reverts commit d54367545e93d361171579778141823ef804a99f, introduced
in https://github.com/NixOS/nixpkgs/pull/525772, since the patch is no longer needed.
---
 pkgs/by-name/ob/obsidian/package.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index cc05f17a170a..ae6691414c59 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -6,7 +6,6 @@
   electron,
   makeDesktopItem,
   imagemagick,
-  asar,
   autoPatchelfHook,
   writeScript,
   _7zz,
@@ -86,20 +85,10 @@ let
       autoPatchelfHook
       makeWrapper
       imagemagick
-      asar
     ];
     installPhase = ''
       runHook preInstall
       mkdir -p $out/bin
-
-      # Mark Obsidian's app:// scheme `corsEnabled` to fix the internal PDF
-      # viewer; see https://github.com/NixOS/nixpkgs/pull/525772 for details.
-      # Remove once upstream registers the scheme with `corsEnabled`.
-      asar extract resources/app.asar app-src
-      substituteInPlace app-src/main.js \
-        --replace-fail "supportFetchAPI: true," "supportFetchAPI: true, corsEnabled: true,"
-      asar pack app-src resources/app.asar
-
       makeWrapper ${electron}/bin/electron $out/bin/obsidian \
         --add-flags $out/share/obsidian/app.asar \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-wayland-ime=true --wayland-text-input-version=3}}" \
