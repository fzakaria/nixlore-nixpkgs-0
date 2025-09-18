From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wip: point to fork with improved arch detection patch
Date: Thu, 18 Sep 2025 12:33:41 +0000
Message-ID: <444018.patch.8dc7dbbed85d@nixpkgs.nixlore.dev>
In-Reply-To: <444018@nixpkgs.nixlore.dev>
References: <444018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444018/commits/8dc7dbbed85d369efc869c5287594843f0649e09
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hm/package.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/hm/hm/package.nix b/pkgs/by-name/hm/hm/package.nix
index 4b07d5281eae..17b367c770ce 100644
--- a/pkgs/by-name/hm/hm/package.nix
+++ b/pkgs/by-name/hm/hm/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchFromGitHub,
   fetchpatch,
   gitUpdater,
   cmake,
@@ -12,22 +12,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "hm";
   version = "18.0";
 
-  src = fetchFromGitLab {
-    domain = "vcgit.hhi.fraunhofer.de";
-    owner = "jvet";
+  src = fetchFromGitHub {
+    owner = "johnrichardrinehart";
     repo = "HM";
-    tag = "HM-${finalAttrs.version}";
-    hash = "sha256-zWBwrnCNKi2sIopdu2XQj/7IoTsJQzlcIFNNKM0glDQ=";
+    rev = "f3947be0720bfd9ce3312478d64cd35a619c5eae";
+    hash = "sha256-kY7YE+S1NJs9yjUnVKjZ8jbIJm/nv/s0DNmNZej66b8=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-building-on-arm.patch";
-      url = "https://vcgit.hhi.fraunhofer.de/jvet/HM/-/commit/fd37cd88f557478b591dc0b9157d027354d82e2f.patch";
-      hash = "sha256-xP54lBvDabc9Dy1UklH2BJH7fUGLTA4sf9WLt7WzoU8=";
-    })
-  ];
-
   cmakeFlags = [
     (lib.cmakeBool "HIGH_BITDEPTH" true)
   ];
