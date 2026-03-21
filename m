From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostty: add missing GStreamer dependencies
Date: Sat, 21 Mar 2026 18:17:47 +0000
Message-ID: <502010.patch.ca4595bcfb8f@nixpkgs.nixlore.dev>
In-Reply-To: <502010@nixpkgs.nixlore.dev>
References: <502010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502010/commits/ca4595bcfb8f7179cf4e96727af039018b8412b1
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ghostty 1.2.0 added the ability to play audio snippets when encountering
a bell character (BEL) using GStreamer. Before this commit, however,
GStreamer was never listed as a direct dependency, though it was working
for the majority of users, as it was still included as a transitive
dependency from GTK 4 itself, except for one user who managed to crash
Ghostty by trying to play MP3 audio while not having the "good" GStreamer
plugins installed *anywhere* within their system, since only base and bad
plugins are installed by default with GTK 4, and by extension, Ghostty.

See ghostty-org/ghostty#11720 for the initial report.
---
 pkgs/by-name/gh/ghostty/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index f6760feaf14b..087e4fa8b2c6 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -9,6 +9,7 @@
   freetype,
   glib,
   glslang,
+  gst_all_1,
   gtk4-layer-shell,
   harfbuzz,
   libadwaita,
@@ -75,6 +76,9 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     libx11
     gtk4-layer-shell
+    gst_all_1.gstreamer # Used for playing audio, e.g. audible bells
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-base
 
     # OpenGL renderer
     glslang
