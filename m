From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wayvr: fix cage path
Date: Thu, 03 Dec 2026 05:40:21 +0000
Message-ID: <596920.patch.e1f6acbd50e1@nixpkgs.nixlore.dev>
In-Reply-To: <596920@nixpkgs.nixlore.dev>
References: <596920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596920/commits/e1f6acbd50e19a838c6448d2466adf223315cb24
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayvr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index 97acb7c00408..891f80b37ff2 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -1,6 +1,7 @@
 {
   alsa-lib,
   autoPatchelfHook,
+  cage,
   cmake,
   dav1d,
   dbus,
@@ -96,6 +97,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace wlx-common/src/pactl_wrapper.rs \
       --replace-fail '"pactl"' '"${lib.getExe' pulseaudio "pactl"}"'
 
+    substituteInPlace dash-frontend/src/views/app_launcher.rs \
+      --replace-fail '"cage"' '"${lib.getExe cage}"'
     # steam_utils also calls xdg-open as well as steam. Those should probably be pulled from the environment
     substituteInPlace dash-frontend/src/util/steam_utils.rs \
       --replace-fail '"pkill"' '"${lib.getExe' procps "pkill"}"'
