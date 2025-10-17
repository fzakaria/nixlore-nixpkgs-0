From: "Linda Siemons" <linda@catbrained.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak6-client: 6.0.0-beta2 -> 6.0.0-beta3.1
Date: Fri, 17 Oct 2025 06:53:20 +0000
Message-ID: <452841.patch.386415a44fed@nixpkgs.nixlore.dev>
In-Reply-To: <452841@nixpkgs.nixlore.dev>
References: <452841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452841/commits/386415a44fedb9774b50f21f47eabb722578889e
X-GitHub-Login: catbrained
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Teamspeak now supports screenshare on Wayland, which requires Pipewire.

Release notes (6.0.0-beta3): https://community.teamspeak.com/t/teamspeak-6-0-0-beta3-foundation-i-update/62417
Release notes (6.0.0-beta3.1): https://community.teamspeak.com/t/hotfix-teamspeak-6-0-0-beta3-1-foundation-i-hotfix/62449
---
 pkgs/by-name/te/teamspeak6-client/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index a05263c1353d..3f3b138a948f 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -22,6 +22,7 @@
   libxkbcommon,
   libgbm,
   nss,
+  pipewire,
   udev,
   libGL,
   xorg,
@@ -29,11 +30,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "teamspeak6-client";
-  version = "6.0.0-beta2";
+  version = "6.0.0-beta3.1";
 
   src = fetchurl {
     url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.gz";
-    hash = "sha256-3jNPv3uQ2RztR1p4XQNLUg5IVrvW/dcdtqXdiGJKVSs=";
+    hash = "sha256-CWKyn49DSWgrkJyYcPwKUz2PBykvFQc1f7G/yvrHbWU=";
   };
 
   sourceRoot = ".";
@@ -55,6 +56,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     libxkbcommon
     libgbm
     nss
+    pipewire
     xorg.libX11
     xorg.libXScrnSaver
     xorg.libXdamage
@@ -102,6 +104,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           udev
           libGL
           libpulseaudio
+          pipewire
         ]
       }"
 
