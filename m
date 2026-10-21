From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] audiobookshelf: use ffmpeg_8-headless
Date: Wed, 21 Oct 2026 06:58:39 +0000
Message-ID: <576710.patch.ae51d08b6da3@nixpkgs.nixlore.dev>
In-Reply-To: <576710@nixpkgs.nixlore.dev>
References: <576710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576710/commits/ae51d08b6da358dca79a1f1e46a44b51e9c5a565
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 9562f7ecd51e..fa0e36ad67bd 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -4,7 +4,7 @@
   buildNpmPackage,
   callPackage,
   nodejs_24,
-  ffmpeg_8-full,
+  ffmpeg_8-headless,
   nunicode,
   typescript_5,
   jq,
@@ -39,10 +39,10 @@ buildNpmPackage (finalAttrs: {
   makeWrapperArgs = [
     "--set"
     "FFMPEG_PATH"
-    (lib.getExe ffmpeg_8-full)
+    (lib.getExe ffmpeg_8-headless)
     "--set"
     "FFPROBE_PATH"
-    (lib.getExe' ffmpeg_8-full "ffprobe")
+    (lib.getExe' ffmpeg_8-headless "ffprobe")
     "--set"
     "NODE_ENV"
     "production"
