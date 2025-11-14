From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] music-assistant: fix `pytestCheckPhase` by pinning to `ffmpeg_7`
Date: Fri, 14 Nov 2025 18:10:23 +0000
Message-ID: <461660.patch.a1da551a7c15@nixpkgs.nixlore.dev>
In-Reply-To: <461660@nixpkgs.nixlore.dev>
References: <461660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461660/commits/a1da551a7c158d6f02f2322738188e9d6d69e421
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only officially supports ffmpeg 6.1 and 7 and is not yet
compatible with ffmpeg_8.

https://hydra.nixos.org/build/313189441

https://github.com/music-assistant/server/blob/2.6.2/Dockerfile.base#L23-L25

https://github.com/music-assistant/server/blob/2.6.2/DEVELOPMENT.md?plain=1#L5

Co-authored-by: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 pkgs/by-name/mu/music-assistant/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index d85831328d30..01fdcd891f5c 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -2,7 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
-  ffmpeg-headless,
+  ffmpeg_7-headless,
   nixosTests,
   replaceVars,
   providers ? [ ],
@@ -59,8 +59,8 @@ python.pkgs.buildPythonApplication rec {
 
   patches = [
     (replaceVars ./ffmpeg.patch {
-      ffmpeg = "${lib.getBin ffmpeg-headless}/bin/ffmpeg";
-      ffprobe = "${lib.getBin ffmpeg-headless}/bin/ffprobe";
+      ffmpeg = "${lib.getBin ffmpeg_7-headless}/bin/ffmpeg";
+      ffprobe = "${lib.getBin ffmpeg_7-headless}/bin/ffprobe";
     })
 
     # Look up librespot from PATH at runtime
