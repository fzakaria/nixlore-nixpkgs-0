From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] voxtype: 0.4.9 -> 0.4.16, add dotool
Date: Thu, 08 Jan 2026 11:05:23 +0000
Message-ID: <478040.patch.407721f0fa21@nixpkgs.nixlore.dev>
In-Reply-To: <478040@nixpkgs.nixlore.dev>
References: <478040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478040/commits/407721f0fa21e1e1452e3703c028dd7d1f013c9c
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add dotool to the wrapper path as a new output driver introduced in
v0.4.16 for better keyboard layout support and KDE/GNOME compatibility.

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/by-name/vo/voxtype/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 713612757a43..c45b1e7e1b47 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -9,6 +9,7 @@
   alsa-lib,
   libclang,
   makeWrapper,
+  dotool,
   wtype,
   wl-clipboard,
   ydotool,
@@ -16,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "voxtype";
-  version = "0.4.9";
+  version = "0.4.16";
 
   src = fetchFromGitHub {
     owner = "peteonrails";
     repo = "voxtype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DSxn41dNlxyNot7btnx2yErp0Ehj3zUZ9F1e+mhZvM0=";
+    hash = "sha256-4sIiZi/VDMamGMRZZSrMcOwTk8mOvKkwQGtRYUhKfLE=";
   };
 
-  cargoHash = "sha256-/KShjpQe3d5lbE9UzkGIFmf31Xb3vdxiFKRS8wtWf1M=";
+  cargoHash = "sha256-M7XTk/f20m3OHzns3Pnk/I7wWH6GUUCzgVLHvH9xznw=";
 
   nativeBuildInputs = [
     pkg-config
@@ -48,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/voxtype \
       --prefix PATH : ${
         lib.makeBinPath [
+          dotool
           wtype
           wl-clipboard
           ydotool
