From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] obs-noise: 1.0.0 -> 1.1.1
Date: Sat, 14 Nov 2026 05:39:12 +0000
Message-ID: <587974.patch.5bf302369623@nixpkgs.nixlore.dev>
In-Reply-To: <587974@nixpkgs.nixlore.dev>
References: <587974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587974/commits/5bf3023696233664beb38106fcd46b6a0156b33d
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/plugins/obs-noise.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-noise.nix b/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
index 7e22d2caeacd..ff8858cc946c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
@@ -8,23 +8,18 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-noise";
-  version = "1.0.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "FiniteSingularity";
     repo = "obs-noise";
     rev = "v${version}";
-    hash = "sha256-D9vGXCrmQ8IDRmL8qZ1ZBiOz9AjhKm45W37zC16kRCk=";
+    hash = "sha256-koU3xqGZ3gWBGd+EMDG/GkarSB9rZibFasprMSqVFg8=";
   };
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
-  postFixup = ''
-    mv $out/data/obs-plugins/${pname}/shaders $out/share/obs/obs-plugins/${pname}/
-    rm -rf $out/data $out/obs-plugins
-  '';
-
   meta = {
     description = "Plug-in for noise generation and noise effects for OBS";
     homepage = "https://github.com/FiniteSingularity/obs-noise";
