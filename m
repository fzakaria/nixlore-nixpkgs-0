From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uvwasi: 0.0.21 -> 0.0.23
Date: Tue, 02 Sep 2025 22:01:54 +0000
Message-ID: <439731.patch.10ebcf82a8ed@nixpkgs.nixlore.dev>
In-Reply-To: <439731@nixpkgs.nixlore.dev>
References: <439731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439731/commits/10ebcf82a8ed40d99b906b558d3d7bfc9592f1ce
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
