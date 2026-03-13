From: "Sinofine Lotusie" <i@sinofine.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgphoto2: fix bluetooth problem
Date: Fri, 13 Mar 2026 21:35:59 +0000
Message-ID: <499681.patch.9436051ba441@nixpkgs.nixlore.dev>
In-Reply-To: <499681@nixpkgs.nixlore.dev>
References: <499681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499681/commits/9436051ba441d02f966da6aa1c226c90006c78bf
X-GitHub-Login: Sinofine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgphoto2/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
index 5c3070a9e6ed..6ab1bb580e07 100644
--- a/pkgs/by-name/li/libgphoto2/package.nix
+++ b/pkgs/by-name/li/libgphoto2/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   buildPackages,
   autoreconfHook,
   pkg-config,
@@ -27,6 +28,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-gv84HD/ZjmAa0EpuYtUTGLcC7+BE8kWi4ut+RlvQvow=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/gphoto/libgphoto2/commit/7c5e5f66bb1a113123e289c221728a2eaee2411f.patch";
+      sha256 = "0rxw1895iy6pk34jhzx43qlm45xpb4b2m1nibfiwjm1yh4kg71c8";
+    })
+  ];
+
   depsBuildBuild = [ pkg-config ];
 
   nativeBuildInputs = [
