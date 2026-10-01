From: "ArisoN" <arison@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termusic: build with mpv, gstreamer and cover support
Date: Thu, 01 Oct 2026 19:48:23 +0000
Message-ID: <569149.patch.aafbdc94bafc@nixpkgs.nixlore.dev>
In-Reply-To: <569149@nixpkgs.nixlore.dev>
References: <569149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569149/commits/aafbdc94bafc392450d8239e872ba30a3ddac521
X-GitHub-Login: ArisoN-ext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable every playback backend and all terminal cover protocols,
matching upstream's make all-backends:
- rusty
- mpv
- gstreamer
---
 pkgs/by-name/te/termusic/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termusic/package.nix b/pkgs/by-name/te/termusic/package.nix
index 8ca793b8aaef..dd91891aa281 100644
--- a/pkgs/by-name/te/termusic/package.nix
+++ b/pkgs/by-name/te/termusic/package.nix
@@ -31,7 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   useNextest = true;
 
-  buildFeatures = [ "rusty-libopus" ];
+  buildFeatures = [
+    "rusty-libopus"
+    "all-backends"
+    "cover"
+  ];
 
   nativeBuildInputs = [
     pkg-config
