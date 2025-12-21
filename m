From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mkchromecast-unstable: 2022-10-31 -> 2025-06-01
Date: Sun, 21 Dec 2025 20:05:38 +0000
Message-ID: <473070.patch.6ad26e39e09f@nixpkgs.nixlore.dev>
In-Reply-To: <473070@nixpkgs.nixlore.dev>
References: <473070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473070/commits/6ad26e39e09f5700805f9ad3cf71c2c83222d474
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates mkchromecast to the latest commit and migrates from youtube-dl to
yt-dlp. Includes a patch from upstream PR #480 to update README
documentation to reflect the yt-dlp migration.
---
 .../networking/mkchromecast/default.nix       | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
index 03b835b042c4..fe78d600b9ab 100644
--- a/pkgs/applications/networking/mkchromecast/default.nix
+++ b/pkgs/applications/networking/mkchromecast/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   python3Packages,
   sox,
   flac,
@@ -11,7 +12,7 @@
   vorbis-tools,
   pulseaudio,
   nodejs,
-  youtube-dl,
+  yt-dlp,
   opusTools,
   gst_all_1,
   enableSonos ? true,
@@ -27,23 +28,32 @@ let
     gst_all_1.gstreamer
     nodejs
     ffmpeg
-    youtube-dl
+    yt-dlp
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ pulseaudio ];
 
 in
 python3Packages.buildPythonApplication {
   pname = "mkchromecast-unstable";
-  version = "2022-10-31";
+  version = "2025-06-01";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "muammar";
     repo = "mkchromecast";
-    rev = "0de9fd78c4122dec4f184aeae2564790b45fe6dc";
-    sha256 = "sha256-dxsIcBPrZaXlsfzOEXhYj2qoK5LRducJG2ggMrMMl9Y=";
+    rev = "6e583366ae23b56a33c1ad4ca164e04d64174538";
+    hash = "sha256-CtmOkQAqUNn7+59mWEfAsgtWmGcXD3eE9j2t3sLnXms=";
   };
 
+  patches = [
+    # Update README to use yt-dlp instead of youtube-dl
+    # https://github.com/muammar/mkchromecast/pull/480
+    (fetchpatch2 {
+      url = "https://github.com/muammar/mkchromecast/commit/0a0eec9bf4a6c000c828b83a864cebe18ce64c2b.patch";
+      hash = "sha256-sLzL2/HDYfO0+N8v8aJX3dl7LBSE5yWa0zR89dZkg84=";
+    })
+  ];
+
   buildInputs = lib.optional stdenv.hostPlatform.isLinux qtwayland;
   propagatedBuildInputs =
     with python3Packages;
