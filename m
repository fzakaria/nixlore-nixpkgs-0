From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-mute-filter: 0.3.0 -> 0.4.0
Date: Mon, 30 Nov 2026 02:39:54 +0000
Message-ID: <595335.patch.ac17029c0d8c@nixpkgs.nixlore.dev>
In-Reply-To: <595335@nixpkgs.nixlore.dev>
References: <595335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595335/commits/ac17029c0d8cd3c764f205a7d0c412553e40f219
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../video/obs-studio/plugins/obs-mute-filter.nix      | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
index 5f94c4fc061e..f51b5f68eb9c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
@@ -8,25 +8,18 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-mute-filter";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "norihiro";
     repo = "obs-mute-filter";
     rev = version;
-    hash = "sha256-UVYN9R7TnwD3a+KIYTXvxOQWfNUtR8cSWUoKZuNoBJc=";
+    hash = "sha256-js6WNKHJeSRmaysM2sOquY3XhbbXxuD1fG3zVEL0j6E=";
   };
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
-  postInstall = ''
-    mkdir $out/lib $out/share
-    mv $out/obs-plugins/64bit $out/lib/obs-plugins
-    rm -rf $out/obs-plugins
-    mv $out/data $out/share/obs
-  '';
-
   meta = {
     description = "OBS Studio plugin to mute audio of a source";
     homepage = "https://github.com/norihiro/obs-mute-filter";
