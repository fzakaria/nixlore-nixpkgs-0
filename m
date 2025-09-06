From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uvwasi: 0.0.21 -> 0.0.23
Date: Sat, 06 Sep 2025 07:08:28 +0000
Message-ID: <440604.patch.d1c01cf0f8a2@nixpkgs.nixlore.dev>
In-Reply-To: <440604@nixpkgs.nixlore.dev>
References: <440604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440604/commits/d1c01cf0f8a22b70b0c78047dadff6efafaa91cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10ebcf82a8ed40d99b906b558d3d7bfc9592f1ce)
---
 pkgs/by-name/uv/uvwasi/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/uv/uvwasi/package.nix b/pkgs/by-name/uv/uvwasi/package.nix
index a01f7f21c4cc..3fce30a0c1c6 100644
--- a/pkgs/by-name/uv/uvwasi/package.nix
+++ b/pkgs/by-name/uv/uvwasi/package.nix
@@ -11,21 +11,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uvwasi";
-  version = "0.0.21";
+  version = "0.0.23";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "uvwasi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-po2Pwqf97JXGKY8WysvyR1vSkqQ4XIF0VQG+83yV9nM=";
+    hash = "sha256-+vz/qTMRRDHV1VE4nny9vYYtarZHk1xoM4EZiah3jnY=";
   };
 
-  # Patch was sent upstream: https://github.com/nodejs/uvwasi/pull/302.
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}/uvwasi' 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}'
-  '';
-
   outputs = [
     "out"
   ];
