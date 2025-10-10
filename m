From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] reco: 5.0.2 -> 5.1.1
Date: Fri, 10 Oct 2025 14:27:08 +0000
Message-ID: <450691.patch.060af028c00e@nixpkgs.nixlore.dev>
In-Reply-To: <450691@nixpkgs.nixlore.dev>
References: <450691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450691/commits/060af028c00ecb4756c5cad8deabdce384fbac37
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ryonakano/reco/compare/5.0.2...5.1.1

Note that the `granite` meson option is disabled by default, so the
granite dependency will automatically be skipped even it is available.

Also switch to livechart-2 (elementary's fork) so we can drop livechart.
---
 pkgs/by-name/re/reco/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/reco/package.nix b/pkgs/by-name/re/reco/package.nix
index 27742087dc43..0dfff8cefcbb 100644
--- a/pkgs/by-name/re/reco/package.nix
+++ b/pkgs/by-name/re/reco/package.nix
@@ -2,13 +2,14 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  blueprint-compiler,
   meson,
   ninja,
   pkg-config,
   vala,
   wrapGAppsHook4,
+  libadwaita,
   libgee,
-  live-chart,
   ryokucha,
   pantheon,
   gst_all_1,
@@ -16,16 +17,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reco";
-  version = "5.0.2";
+  version = "5.1.1";
 
   src = fetchFromGitHub {
     owner = "ryonakano";
     repo = "reco";
     rev = finalAttrs.version;
-    hash = "sha256-uZAcZJLQH0MTI4NSJnZvzYPBFVXGBqAhsjVLAVP/ZwI=";
+    hash = "sha256-vSVWGXC0QJ20t2MRImBwG8ZTrTLE5Z98GO6No80mCUU=";
   };
 
   nativeBuildInputs = [
+    blueprint-compiler
     meson
     ninja
     pkg-config
@@ -34,10 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    libadwaita
     libgee
-    live-chart
+    pantheon.live-chart
     ryokucha
-    pantheon.granite7
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
