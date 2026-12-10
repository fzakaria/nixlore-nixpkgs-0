From: "mikaeladev" <mikaeladev@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpd-discord-rpc: update meta & add update script
Date: Thu, 10 Dec 2026 07:35:15 +0000
Message-ID: <600202.patch.9ed38cf60739@nixpkgs.nixlore.dev>
In-Reply-To: <600202@nixpkgs.nixlore.dev>
References: <600202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600202/commits/9ed38cf60739850adfa775686f3e0346ebbdba99
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-discord-rpc/package.nix | 22 ++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-discord-rpc/package.nix b/pkgs/by-name/mp/mpd-discord-rpc/package.nix
index bf94df7af8ce..f9050b70a785 100644
--- a/pkgs/by-name/mp/mpd-discord-rpc/package.nix
+++ b/pkgs/by-name/mp/mpd-discord-rpc/package.nix
@@ -1,9 +1,10 @@
 {
-  lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
   pkg-config,
   openssl,
+  lib,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -13,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "JakeStanger";
     repo = "mpd-discord-rpc";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-vP6d5HxlfLSIobWm7h34ttHjzpx+UZKE6Iyj9QfTRl0=";
   };
 
@@ -27,10 +28,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
-    description = "Rust application which displays your currently playing song / album / artist from MPD in Discord using Rich Presence";
-    homepage = "https://github.com/JakeStanger/mpd-discord-rpc/";
-    changelog = "https://github.com/JakeStanger/mpd-discord-rpc/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    description = "Displays your MPD status in Discord using Rich Presence";
+
+    longDescription = ''
+      Rust application which displays your currently playing song/album/artist
+      from MPD in Discord using Rich Presence.
+    '';
+
+    homepage = "https://github.com/JakeStanger/mpd-discord-rpc";
+    changelog = finalAttrs.meta.homepage + "/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.mikaeladev ];
     mainProgram = "mpd-discord-rpc";
