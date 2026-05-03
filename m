From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] live555: fix changelog and update script
Date: Sun, 03 May 2026 09:50:59 +0000
Message-ID: <516067.patch.6eafdc5e61e3@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/6eafdc5e61e360251f49d3a1c9f019d95c030cfe
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new location
---
 pkgs/by-name/li/live555/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/live555/package.nix b/pkgs/by-name/li/live555/package.nix
index 114959d2ae80..340b87a855b8 100644
--- a/pkgs/by-name/li/live555/package.nix
+++ b/pkgs/by-name/li/live555/package.nix
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     #!nix-shell -i bash -p curl common-updater-scripts
 
     # Expect the text in format of '2025.05.24:'
-    new_version="$(curl -s http://www.live555.com/liveMedia/public/changelog.txt |
+    new_version="$(curl -s ${finalAttrs.meta.changelog} |
       head -n1 | tr -d ':')"
     update-source-version live555 "$new_version"
   '';
@@ -148,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "http://www.live555.com/liveMedia/";
     description = "Set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP)";
-    changelog = "http://www.live555.com/liveMedia/public/changelog.txt";
+    changelog = "https://download.live555.com/changelog.txt";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
     platforms = lib.platforms.unix;
