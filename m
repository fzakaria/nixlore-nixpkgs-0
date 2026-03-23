From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svt-av1: 3.1.2 -> 4.1.0
Date: Mon, 23 Mar 2026 23:04:52 +0000
Message-ID: <483169.c4114279389@nixpkgs.nixlore.dev>
In-Reply-To: <483169@nixpkgs.nixlore.dev>
References: <483169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483169#issuecomment-4114279389
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A patch from ffmpeg 8.1 needs to be backported as the SVT-AV1 API changed:

```patch
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 6310aff338aa..5977df46ec68 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -509,6 +509,13 @@ stdenv.mkDerivation (
           url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/d1ed5c06e3edc5f2b5f3664c80121fa55b0baa95";
           hash = "sha256-2NVkIhQVS1UQJVYuDdeH+ZvWYKVbtwW9Myu5gx7JnbA=";
         })
+      ]
+      ++ optionals (lib.versionOlder version "8.1") [
+        (fetchpatch2 {
+          name = "svt-av1-4.0.0-compat.patch";
+          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/a5d4c398b411a00ac09d8fe3b66117222323844c";
+          hash = "sha256-peIXXU5+5DRQc3Xdpz5V+xIN7Vohs0Dlal6mHiMryXc=";
+        })
       ];

     configurePlatforms = [ ];
```

gst-plugins-bad also needs a similar backport:

```patch
diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 7a86bec8d746..8a57eac236a5 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -132,6 +132,12 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./fix-paths.patch {
       inherit (addDriverRunpath) driverLink;
     })
+
+    (fetchpatch {
+      url = "https://github.com/GStreamer/gstreamer/commit/a6cdd54b4d8f283cee21b7f5c60258d672f23f95.patch";
+      hash = "sha256-VkAmmtHYfiNtqv5pprPPQ9M+NCkOzmnL9QioMXtHpoQ=";
+      stripLen = 2;
+    })
   ];

   nativeBuildInputs = [
```
