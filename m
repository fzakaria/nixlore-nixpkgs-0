From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-oscilloscope: fix build with glibc 2.44
Date: Thu, 26 Nov 2026 19:39:22 +0000
Message-ID: <593785.patch.ac8ed00860d6@nixpkgs.nixlore.dev>
In-Reply-To: <593785@nixpkgs.nixlore.dev>
References: <593785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593785/commits/ac8ed00860d6ea84e25dc93d2e678a51a7977f44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Opus 5.5)
(cherry picked from commit 4c29e88ed30b54e8d2dd746ca736b231ff8fa28c)
---
 pkgs/by-name/ii/iio-oscilloscope/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
index b7629281cdc8..4626dd58bdb2 100644
--- a/pkgs/by-name/ii/iio-oscilloscope/package.nix
+++ b/pkgs/by-name/ii/iio-oscilloscope/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   pkg-config,
   wrapGAppsHook3,
@@ -32,6 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-lAP8rI1YnBMmwWBDxfQOV5W8NYscQbb7lh/ZhG893p0=";
   };
 
+  patches = [
+    # Fix -Wdiscarded-qualifiers errors with glibc 2.44's const-preserving strchr
+    (fetchpatch2 {
+      url = "https://github.com/analogdevicesinc/iio-oscilloscope/commit/1e2b49ac934c352d3698d874e00c1d35cf36a2a8.patch?full_index=1";
+      hash = "sha256-KzIPYNJXBIssdBQ4obD4QwfBSfgiQ2AcBc6GWhAOwIM=";
+    })
+  ];
+
   postPatch = ''
     # error: 'idx' may be used uninitialized
     substituteInPlace plugins/lidar.c --replace-fail "int i, j, idx;" "int i, j, idx = 0;"
