From: =?utf-8?q?W=C3=B6lfchen?= <w-lfchen@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obsidian: pin electron to 39
Date: Sat, 18 Apr 2026 11:32:55 +0000
Message-ID: <511137.patch.254992f32782@nixpkgs.nixlore.dev>
In-Reply-To: <511137@nixpkgs.nixlore.dev>
References: <511137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511137/commits/254992f32782aaca369eb0d4cbcc9214ada014a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88986586e5f8a57e43b5137c92391ad5603f2fad)
---
 pkgs/by-name/ob/obsidian/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index b99dcbf8c905..4ed92ac7ca8c 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -3,7 +3,7 @@
   fetchurl,
   lib,
   makeWrapper,
-  electron,
+  electron_39, # as in upstream bundle, see https://github.com/NixOS/nixpkgs/pull/510075
   makeDesktopItem,
   imagemagick,
   writeScript,
@@ -77,7 +77,7 @@ let
     installPhase = ''
       runHook preInstall
       mkdir -p $out/bin
-      makeWrapper ${electron}/bin/electron $out/bin/obsidian \
+      makeWrapper ${electron_39}/bin/electron $out/bin/obsidian \
         --add-flags $out/share/obsidian/app.asar \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-wayland-ime=true --wayland-text-input-version=3}}" \
         --add-flags ${lib.escapeShellArg commandLineArgs}
