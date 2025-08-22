From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ffmpeg: fixup to make rebuild count lower
Date: Fri, 22 Aug 2025 19:24:54 +0000
Message-ID: <435958.patch.ded0cc94eefe@nixpkgs.nixlore.dev>
In-Reply-To: <435958@nixpkgs.nixlore.dev>
References: <435958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435958/commits/ded0cc94eefe85d37163de993c5ba79dc2f933b6
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 9e6fba364ea0..940dd6c9ffc2 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -575,12 +575,14 @@ stdenv.mkDerivation (
       # Ffmpeg > 4 doesn't know about the flag anymore
       (enableFeature buildAvresample "avresample")
     ]
+    ++ [
+      (enableFeature buildAvutil "avutil")
+    ]
     ++ optionals (lib.versionOlder version "8.0") [
       # FFMpeg >= 8 doesn't know about the flag anymore
       (enableFeature (buildPostproc && withGPL) "postproc")
     ]
     ++ [
-      (enableFeature buildAvutil "avutil")
       (enableFeature buildSwresample "swresample")
       (enableFeature buildSwscale "swscale")
     ]
@@ -824,10 +826,10 @@ stdenv.mkDerivation (
       perl
       pkg-config
     ]
-    # Texinfo version 7.1 introduced breaking changes, which older versions of ffmpeg do not handle.
-    ++ (if versionOlder version "5" then [ texinfo6 ] else [ texinfo ])
     # 8.0 is only compatible with nasm, and we don't want to rebuild all older ffmpeg builds at this moment.
     ++ (if versionOlder version "8.0" then [ yasm ] else [ nasm ])
+    # Texinfo version 7.1 introduced breaking changes, which older versions of ffmpeg do not handle.
+    ++ (if versionOlder version "5" then [ texinfo6 ] else [ texinfo ])
     ++ optionals withCudaLLVM [ clang ]
     ++ optionals withCudaNVCC [ cuda_nvcc ];
 
