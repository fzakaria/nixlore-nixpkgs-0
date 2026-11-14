From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] obs-retro-effects: 1.0.2 -> 1.1.1
Date: Sat, 14 Nov 2026 05:39:11 +0000
Message-ID: <587974.patch.026667a08379@nixpkgs.nixlore.dev>
In-Reply-To: <587974@nixpkgs.nixlore.dev>
References: <587974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587974/commits/026667a08379bb8f29bd6c05ebf080331b4f375b
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-retro-effects.nix     | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
index d1cb8e56836f..9c2f57fe72a5 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
@@ -8,24 +8,18 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-retro-effects";
-  version = "1.0.2";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "FiniteSingularity";
     repo = "obs-retro-effects";
     rev = "${version}";
-    hash = "sha256-oQGXBd/KGPGTK+CoomMjjgrnxTqVIefEKqKH11SPHSY=";
+    hash = "sha256-bqkviTA8ZjXU5d83/xxp6TNmiM/YuYImRTSneDo3SJ4=";
   };
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
-  postFixup = ''
-    mv $out/data/obs-plugins/${pname}/shaders $out/share/obs/obs-plugins/${pname}/
-    rm -rf $out/obs-plugins
-    rm -rf $out/data
-  '';
-
   meta = {
     description = "Collection of OBS filters to give your stream that retro feel";
     homepage = "https://github.com/FiniteSingularity/obs-retro-effects";
