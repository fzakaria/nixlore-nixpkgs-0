From: "Zahid Kizmaz" <tech@zahid.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.droidcam-obs: 2.4.1 -> 2.5.0
Date: Fri, 10 Jul 2026 06:24:28 +0000
Message-ID: <540222.patch.5e187cd01b50@nixpkgs.nixlore.dev>
In-Reply-To: <540222@nixpkgs.nixlore.dev>
References: <540222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540222/commits/5e187cd01b50bab7a59256feb9e5535355089102
X-GitHub-Login: zahidkizmaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/droidcam-obs/default.nix    | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
index d296352940d5..0f5090b0bed9 100644
--- a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   obs-studio,
   ffmpeg,
   libjpeg,
@@ -13,24 +12,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "droidcam-obs";
-  version = "2.4.1";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "dev47apps";
     repo = "droidcam-obs-plugin";
     tag = finalAttrs.version;
-    sha256 = "sha256-hxG/v15Q4D+6LU4BNV6ErSa1WvPk4kMPl07pIqiMcc4=";
+    hash = "sha256-JPAQoGZFzTIdBQ7GpCPaYUVPkkcBdCRFkVPU+nyRa7Q=";
   };
 
-  patches = [
-    # Fix build with ffmpeg 8 / libavcodec 62
-    # TODO: Drop this once v2.4.3+ is released
-    (fetchpatch {
-      url = "https://github.com/dev47apps/droidcam-obs-plugin/commit/73ec2a01e234e6b2287866c25b4242dca6d9d2f6.patch";
-      hash = "sha256-AI2Z9i3+KfvmpyVX9WwX3jcA1hyUZiFO7kWRsb+8/10=";
-    })
-  ];
-
   preBuild = ''
     mkdir ./build
   '';
