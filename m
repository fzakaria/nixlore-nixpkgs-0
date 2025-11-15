From: "Raphael Zimmermann" <mail@raphael.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjfx: pin to ffmpeg 7 to fix build
Date: Sat, 15 Nov 2025 13:14:14 +0000
Message-ID: <461918.patch.8b81c41b0aa7@nixpkgs.nixlore.dev>
In-Reply-To: <461918@nixpkgs.nixlore.dev>
References: <461918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461918/commits/8b81c41b0aa7e7d6f21cd07ab450fc2cc32c4522
X-GitHub-Login: raphiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjfx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index d5d157ad6a86..b561775f4e3e 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -20,8 +20,8 @@
   libXxf86vm,
   glib,
   alsa-lib,
-  ffmpeg,
-  ffmpeg-headless,
+  ffmpeg_7,
+  ffmpeg_7-headless,
 
   writeText,
 
@@ -96,7 +96,7 @@ stdenv.mkDerivation {
     libXxf86vm
     glib
     alsa-lib
-    (if atLeast21 then ffmpeg else ffmpeg-headless)
+    (if atLeast21 then ffmpeg_7 else ffmpeg_7-headless)
   ];
 
   mitmCache = gradle_openjfx.fetchDeps {
