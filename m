From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] soapyaudio: 0.1.1 -> 0.1.2
Date: Sat, 31 Oct 2026 12:31:27 +0000
Message-ID: <581390.patch.3d4c3421a1d4@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/3d4c3421a1d4e25361b53da014588d4e60133f4f
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyaudio/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/so/soapyaudio/package.nix b/pkgs/by-name/so/soapyaudio/package.nix
index 2d9b8da84df3..1ed63407c06c 100644
--- a/pkgs/by-name/so/soapyaudio/package.nix
+++ b/pkgs/by-name/so/soapyaudio/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   hamlib,
@@ -16,23 +15,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapyaudio";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyAudio";
     tag = "soapy-audio-${finalAttrs.version}";
-    hash = "0minlsc1lvmqm20vn5hb4im7pz8qwklfy7sbr2xr73xkrbqdahc0";
+    hash = "sha256-0o1HxqzYhZY2qbG/YG7VbWvXqDHBs0hkpw/xRDm5AdM=";
   };
 
-  patches = [
-    # CMake < 3.5.0 fix. Remove when (https://github.com/pothosware/SoapyAudio/pull/23 is merged && next version bump).
-    (fetchpatch {
-      url = "https://github.com/pothosware/SoapyAudio/pull/23/commits/265c6f043762810b369490398956c5e511ca5261.patch";
-      hash = "sha256-eqx/7i7jewkHm0M54rtEhznDRN9iPeIlgwHMJY9pN9g=";
-    })
-  ];
-
   strictDeps = true;
   __structuredAttrs = true;
 
