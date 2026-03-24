From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] obs-multi-rtmp: 0.6.0.1 -> 0.7.3.2
Date: Tue, 24 Mar 2026 22:20:58 +0000
Message-ID: <503182.patch.c1e167286201@nixpkgs.nixlore.dev>
In-Reply-To: <503182@nixpkgs.nixlore.dev>
References: <503182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503182/commits/c1e16728620183bd410ade3c7d32634de0816b56
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 .../plugins/obs-multi-rtmp/default.nix        | 22 ++++---------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix
index 368325107282..0d874d40a200 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix
@@ -5,29 +5,19 @@
   obs-studio,
   cmake,
   qtbase,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
   pname = "obs-multi-rtmp";
-  version = "0.6.0.1";
+  version = "0.7.3.2";
 
   src = fetchFromGitHub {
     owner = "sorayuki";
     repo = "obs-multi-rtmp";
-    rev = version;
-    sha256 = "sha256-MRBQY9m6rj8HVdn58mK/Vh07FSm0EglRUaP20P3FFO4=";
+    tag = version;
+    sha256 = "sha256-edhJU06sT+pPovGcMJu4gAYbyaBKZBwSNifvXW06Ui8=";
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
@@ -42,12 +32,8 @@ stdenv.mkDerivation rec {
 
   dontWrapQtApps = true;
 
-  # install dirs changed after 0.5.0.3-OBS30
   postInstall = ''
-    mkdir -p $out/{lib,share/obs/obs-plugins/}
-    mv $out/dist/obs-multi-rtmp/data $out/share/obs/obs-plugins/obs-multi-rtmp
-    mv $out/dist/obs-multi-rtmp/bin/64bit $out/lib/obs-plugins
-    rm -rf $out/dist
+    rm -rf $out/obs-plugins $out/data
   '';
 
   meta = {
