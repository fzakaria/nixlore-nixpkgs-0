From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] chiaki: use pins.nix to pin ffmpeg_7
Date: Sun, 23 Nov 2025 21:57:44 +0000
Message-ID: <464396.patch.66980a08b135@nixpkgs.nixlore.dev>
In-Reply-To: <464396@nixpkgs.nixlore.dev>
References: <464396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464396/commits/66980a08b13511ff21ef19e946eeb938b55b6811
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chiaki/package.nix | 4 ++--
 pkgs/by-name/ch/chiaki/pins.nix    | 5 +++++
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ch/chiaki/pins.nix

diff --git a/pkgs/by-name/ch/chiaki/package.nix b/pkgs/by-name/ch/chiaki/package.nix
index 39720c826f2e..76bba18cd7c4 100644
--- a/pkgs/by-name/ch/chiaki/package.nix
+++ b/pkgs/by-name/ch/chiaki/package.nix
@@ -4,7 +4,7 @@
   fetchgit,
   cmake,
   pkg-config,
-  ffmpeg_7,
+  ffmpeg,
   libopus,
   SDL2,
   libevdev,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    ffmpeg_7 # needs avcodec_close which was removed in ffmpeg 8
+    ffmpeg
     libopus
     libsForQt5.qtbase
     libsForQt5.qtmultimedia
diff --git a/pkgs/by-name/ch/chiaki/pins.nix b/pkgs/by-name/ch/chiaki/pins.nix
new file mode 100644
index 000000000000..f3c1fea81ecd
--- /dev/null
+++ b/pkgs/by-name/ch/chiaki/pins.nix
@@ -0,0 +1,5 @@
+{ ffmpeg_7 }:
+{
+  # needs avcodec_close which was removed in ffmpeg 8
+  ffmpeg = ffmpeg_7;
+}
