From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openur-ffmpeg: freeze ffmpeg version
Date: Fri, 20 Nov 2026 13:50:54 +0000
Message-ID: <590867.patch.661c47520ace@nixpkgs.nixlore.dev>
In-Reply-To: <590867@nixpkgs.nixlore.dev>
References: <590867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590867/commits/661c47520acef1bafe8a1ef9989412fa97a45384
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openur-ffmpeg/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openur-ffmpeg/package.nix b/pkgs/by-name/op/openur-ffmpeg/package.nix
index ce80b6722d5c..85e33339de5a 100644
--- a/pkgs/by-name/op/openur-ffmpeg/package.nix
+++ b/pkgs/by-name/op/openur-ffmpeg/package.nix
@@ -1,15 +1,17 @@
 {
-  ffmpeg_9-headless,
+  ffmpeg-headless,
   fetchpatch2,
   lib,
 }:
 
 let
   version = "9.0.2.508";
+  ffmpegVersion = "9.0.2";
 in
 
-(ffmpeg_9-headless.override {
-  inherit version;
+(ffmpeg-headless.override {
+  version = ffmpegVersion;
+  hash = "sha256-/c6cVfMSF6JJxCuJs58bxBlmBXDJ+jbnC4pELB97Qb0=";
 
   buildFfmpeg = false;
   buildFfplay = false;
@@ -70,6 +72,8 @@ in
 }).overrideAttrs
   (old: {
     pname = "openur-ffmpeg";
+    inherit version;
+    __intentionallyOverridingVersion = true;
 
     patches = old.patches ++ [
       (fetchpatch2 {
