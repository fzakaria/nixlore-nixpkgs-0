From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity: move override into package.nix
Date: Sat, 31 Jan 2026 18:58:27 +0000
Message-ID: <485693.patch.a7ad48d91a50@nixpkgs.nixlore.dev>
In-Reply-To: <485693@nixpkgs.nixlore.dev>
References: <485693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485693/commits/a7ad48d91a50307bc4f7ef3801f572f234808809
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audacity/package.nix | 5 ++++-
 pkgs/top-level/all-packages.nix      | 4 ----
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 6d1b67a6dd2c..55c926e91fbe 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -31,7 +31,7 @@
   libid3tag,
   libopus,
   libuuid,
-  ffmpeg,
+  ffmpeg_7,
   soundtouch,
   portaudio, # given up fighting their portaudio.patch?
   portmidi,
@@ -58,6 +58,9 @@
 # TODO
 # 1. detach sbsms
 
+let
+  ffmpeg = ffmpeg_7;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "audacity";
   version = "3.7.7";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 734fce603364..a87346178166 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9864,10 +9864,6 @@ with pkgs;
 
   audacious = audacious-bare.override { withPlugins = true; };
 
-  audacity = callPackage ../by-name/au/audacity/package.nix {
-    ffmpeg = ffmpeg_7;
-  };
-
   bambootracker-qt6 = bambootracker.override { withQt6 = true; };
 
   awesome = callPackage ../applications/window-managers/awesome {
