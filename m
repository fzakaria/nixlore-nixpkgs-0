From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {punes,punes-qt6}: Fix compat with FFmpeg 8
Date: Fri, 14 Nov 2025 20:27:08 +0000
Message-ID: <461694.patch.93b0b14f3511@nixpkgs.nixlore.dev>
In-Reply-To: <461694@nixpkgs.nixlore.dev>
References: <461694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461694/commits/93b0b14f351121352d8a6308f9093e31d844a943
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/punes/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/pu/punes/package.nix b/pkgs/by-name/pu/punes/package.nix
index 02b06b13a3c9..8d3f22283aad 100644
--- a/pkgs/by-name/pu/punes/package.nix
+++ b/pkgs/by-name/pu/punes/package.nix
@@ -47,8 +47,23 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/punesemu/puNES/commit/ff906e0a79eeac9a2d16783e0accf65748bb275e.patch";
       hash = "sha256-+s7AdaUBgCseQs6Mxat/cDmQ77s6K6J0fUfyihP82jM=";
     })
+
+    # Fix compat with FFmpeg 8, part 1
+    # Remove when version > 0.111
+    (fetchpatch {
+      name = "0003-punes-Dont-use-deprecated-avcodec_close.patch";
+      url = "https://github.com/punesemu/puNES/commit/49f86fcf0fab37d4761b713b0a9e7dc342b8f594.patch";
+      hash = "sha256-l71n+c7W2vJKOJKLgfMfDJtof+UBzcVUgXMTn6ap1XI=";
+    })
   ];
 
+  # Fix compat with FFmpeg 8, part 2
+  # Remove when https://github.com/punesemu/puNES/pull/444 merged & in release
+  postPatch = ''
+    substituteInPlace src/core/recording.c \
+      --replace-fail 'FF_PROFILE_H264_HIGH' 'AV_PROFILE_H264_HIGH'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
