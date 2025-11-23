From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] retroarch-bare: use pins.nix to pin ffmpeg_7
Date: Sun, 23 Nov 2025 21:57:47 +0000
Message-ID: <464396.patch.e1bbb300a4b1@nixpkgs.nixlore.dev>
In-Reply-To: <464396@nixpkgs.nixlore.dev>
References: <464396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464396/commits/e1bbb300a4b1111ef50575199241226c1412c3cd
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix | 4 ++--
 pkgs/by-name/re/retroarch-bare/pins.nix    | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/re/retroarch-bare/pins.nix

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 266ac84cbdf9..44fa61e1b947 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -5,7 +5,7 @@
   alsa-lib,
   dbus,
   fetchFromGitHub,
-  ffmpeg_7,
+  ffmpeg,
   flac,
   freetype,
   gamemode,
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional (runtimeLibs != [ ]) makeBinaryWrapper;
 
   buildInputs = [
-    ffmpeg_7
+    ffmpeg
     flac
     freetype
     libGL
diff --git a/pkgs/by-name/re/retroarch-bare/pins.nix b/pkgs/by-name/re/retroarch-bare/pins.nix
new file mode 100644
index 000000000000..87892a11e15e
--- /dev/null
+++ b/pkgs/by-name/re/retroarch-bare/pins.nix
@@ -0,0 +1,4 @@
+{ ffmpeg_7 }:
+{
+  ffmpeg = ffmpeg_7;
+}
