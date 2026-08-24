From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-move-transition: Fix deprecation errors
Date: Mon, 24 Aug 2026 10:25:21 +0000
Message-ID: <556032.patch.1d31d5d9b1d3@nixpkgs.nixlore.dev>
In-Reply-To: <556032@nixpkgs.nixlore.dev>
References: <556032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556032/commits/1d31d5d9b1d39f6c252f96ed4acf009db9025bc2
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add patch to fix deprecations in obs-studio 32.2.1. This can be
reverted when the next release of obs-move-transition is cut.
---
 .../video/obs-studio/plugins/obs-move-transition.nix      | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
index 99c40bc5fe1b..65d8ca104902 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   obs-studio,
 }:
@@ -17,6 +18,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-YA66qSCchZbA5TowOqn1FNvAtPzxREIChVJleoaImxk=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/exeldro/obs-move-transition/commit/06311ee01d7f436a67b9ca562c41e3bba4f4770f.patch";
+      hash = "sha256-lIV8MBQ17Cue0tDI0vS3P+juj367bpEAFXeo47x7vws=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
