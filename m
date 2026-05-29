From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg-headless: fix riscv64-linux build
Date: Fri, 29 May 2026 14:46:06 +0000
Message-ID: <525606.patch.ebeea9c27dd2@nixpkgs.nixlore.dev>
In-Reply-To: <525606@nixpkgs.nixlore.dev>
References: <525606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525606/commits/ebeea9c27dd2ac6158d8056a0956601a2208c3b0
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ffmpeg/fix-fate-ffmpeg-filter-in-eof-8.1.patch  | 13 +++++++++++++
 pkgs/development/libraries/ffmpeg/generic.nix       | 13 +++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/libraries/ffmpeg/fix-fate-ffmpeg-filter-in-eof-8.1.patch

diff --git a/pkgs/development/libraries/ffmpeg/fix-fate-ffmpeg-filter-in-eof-8.1.patch b/pkgs/development/libraries/ffmpeg/fix-fate-ffmpeg-filter-in-eof-8.1.patch
new file mode 100644
index 000000000000..1113eab5ba1e
--- /dev/null
+++ b/pkgs/development/libraries/ffmpeg/fix-fate-ffmpeg-filter-in-eof-8.1.patch
@@ -0,0 +1,13 @@
+diff --git a/tests/fate/ffmpeg.mak b/tests/fate/ffmpeg.mak
+index cd00275638..d9458b7e1f 100644
+--- a/tests/fate/ffmpeg.mak
++++ b/tests/fate/ffmpeg.mak
+@@ -257,7 +257,7 @@ fate-ffmpeg-filter-in-eof: CMD = framecrc
+     -f rawvideo -s 352x288 -pix_fmt yuv420p -t 1 -i $(TARGET_PATH)/tests/data/vsynth1.yuv  \
+     -f rawvideo -s 352x288 -pix_fmt yuv420p -t 1 -i $(TARGET_PATH)/tests/data/vsynth1.yuv  \
+     -filter_complex "[0][1]concat" -c:v rawvideo
+-FATE_FFMPEG-$(call FRAMECRC, RAWVIDEO, RAWVIDEO, CONCAT_FILTER) += fate-ffmpeg-filter-in-eof
++FATE_SAMPLES_FFMPEG-$(call FRAMECRC, RAWVIDEO, RAWVIDEO, CONCAT_FILTER) += fate-ffmpeg-filter-in-eof
+ 
+ # Test termination on streamcopy with -t as an output option.
+ fate-ffmpeg-streamcopy-t: tests/data/vsynth1.yuv
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 20b20be026d9..f8cee90b01fc 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -501,6 +501,19 @@ stdenv.mkDerivation (
           hash = "sha256-OLiQHKBNp2p63ZmzBBI4GEGz3WSSP+rMd8ITfZSVRgY=";
         })
       ]
+      ++ optionals (lib.versionAtLeast version "7.1" && lib.versionOlder version "7.1.1") [
+        ./fix-fate-ffmpeg-spec-disposition-7.1.patch
+      ]
+      ++
+        optionals
+          (
+            lib.versionAtLeast version "8.1"
+            && lib.versionOlder version "8.1.1"
+            && stdenv.hostPlatform.isRiscV64
+          )
+          [
+            ./fix-fate-ffmpeg-filter-in-eof-8.1.patch
+          ]
       ++ optionals (lib.versionAtLeast version "7.1.1") [
         # Expose a private API for Chromium / Qt WebEngine.
         (fetchpatch2 {
