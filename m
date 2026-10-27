From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rocketchat-desktop: 4.18.2 -> 4.19.0
Date: Tue, 27 Oct 2026 20:13:40 +0000
Message-ID: <579774.patch.e501031a436a@nixpkgs.nixlore.dev>
In-Reply-To: <579774@nixpkgs.nixlore.dev>
References: <579774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579774/commits/e501031a436a42864b79b6dd916ffc59cc29a5ff
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Freshly released, and based on Electron 43, which is important, as
Electron 42 is scheduled to be removed from nixpkgs.

(cherry picked from commit ac6a38d52d7803ab1c5f1e445361f9cddd7cd828)

Hashes differ from the original commit, as the src postFetch patch and
yarn-berry 4.18 from d251914e2366 are not on release-26.05.

Assisted-by: opencode + claude opus 5.5
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index 77433215fb7f..e33eef4972b1 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   node-gyp,
   python3Packages,
-  electron_42,
+  electron_43,
   vips,
   xvfb-run,
   copyDesktopItems,
@@ -17,17 +17,17 @@
 }:
 let
   yarn-berry = yarn-berry_4;
-  electron = electron_42;
+  electron = electron_43;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocketchat-desktop";
-  version = "4.18.2";
+  version = "4.19.0";
 
   src = fetchFromGitHub {
     owner = "RocketChat";
     repo = "Rocket.Chat.Electron";
     tag = finalAttrs.version;
-    hash = "sha256-x8B806RziRk3/PGdy081teX+0fKTlKXwsYQkFtUV9mM=";
+    hash = "sha256-VbOmB+O7HjccdSup90DGirsVh4X4hjp2kgiI9uAv99w=";
   };
 
   patches = [
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes patches;
-    hash = "sha256-WPOGfFgUDFcer/7MSxTC8E+yFJJ/P0NdwekISFX1t9I=";
+    hash = "sha256-L4IX/Kjm+a0vl6aj8L+a/xdzo+MfqfS6LnBr/S3Jtl8=";
   };
 
   nativeBuildInputs = [
