From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffmpeg-livepeer: fix build
Date: Wed, 13 May 2026 05:20:45 +0000
Message-ID: <519649.patch.79c52ce88784@nixpkgs.nixlore.dev>
In-Reply-To: <519649@nixpkgs.nixlore.dev>
References: <519649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519649/commits/79c52ce88784cbc3985a50d363985b73a6477829
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffmpeg-livepeer/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ff/ffmpeg-livepeer/package.nix b/pkgs/by-name/ff/ffmpeg-livepeer/package.nix
index 9cbd88f92ae4..2545fd2e28f3 100644
--- a/pkgs/by-name/ff/ffmpeg-livepeer/package.nix
+++ b/pkgs/by-name/ff/ffmpeg-livepeer/package.nix
@@ -17,6 +17,12 @@
   (old: {
     pname = "ffmpeg-livepeer";
 
+    postPatch = (old.postPatch or "") + ''
+            substituteInPlace libavcodec/tableprint_vlc.h \
+              --replace-fail 'define av_mallocz(s) NULL' 'define av_mallocz(s) NULL
+      #define av_malloc(s) NULL'
+    '';
+
     meta = {
       inherit (old.meta)
         license
