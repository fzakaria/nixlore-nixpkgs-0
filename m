From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-multi-rtmp: 0.6.0.1 -> 0.7.4.5
Date: Thu, 10 Dec 2026 11:13:07 +0000
Message-ID: <600286.patch.5e24d9e0f987@nixpkgs.nixlore.dev>
In-Reply-To: <600286@nixpkgs.nixlore.dev>
References: <600286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600286/commits/5e24d9e0f98729073bfb1f6bed4602fdbae8162a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../plugins/obs-multi-rtmp/package.nix        | 22 ++-----------------
 1 file changed, 2 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
index 735872527641..46b9d4e025a8 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
@@ -5,13 +5,12 @@
   obs-studio,
   cmake,
   qt6,
-  fetchpatch,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-multi-rtmp";
-  version = "0.6.0.1";
+  version = "0.7.4.5";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,18 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "sorayuki";
     repo = "obs-multi-rtmp";
     tag = finalAttrs.version;
-    hash = "sha256-MRBQY9m6rj8HVdn58mK/Vh07FSm0EglRUaP20P3FFO4=";
+    hash = "sha256-A0hhbdfpCZZedXt6pWOGA3h2TdpzYccm8do7OgAe2vY=";
   };
 
-  patches = [
-    # Fix finding QT. Remove after next release.
-    (fetchpatch {
-      url = "https://github.com/sorayuki/obs-multi-rtmp/commit/a1289fdef404b08a7acbbf0d6d0f93da4c9fc087.patch";
-      hash = "sha256-PDkR315y0iem1+LAqGmiqBFUiMBeEgnFW/xd1W2bAu4=";
-      includes = [ "CMakeLists.txt" ];
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     obs-studio
@@ -46,14 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  # install dirs changed after 0.5.0.3-OBS30
-  postInstall = ''
-    mkdir -p $out/{lib,share/obs/obs-plugins/}
-    mv $out/dist/obs-multi-rtmp/data $out/share/obs/obs-plugins/obs-multi-rtmp
-    mv $out/dist/obs-multi-rtmp/bin/64bit $out/lib/obs-plugins
-    rm -rf $out/dist
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
