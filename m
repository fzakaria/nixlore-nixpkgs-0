From: "jujb233" <jujb233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3-mixer: 3.2.4 -> 3.2.6
Date: Tue, 01 Dec 2026 10:56:32 +0000
Message-ID: <596057.patch.c5635f74d5dc@nixpkgs.nixlore.dev>
In-Reply-To: <596057@nixpkgs.nixlore.dev>
References: <596057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596057/commits/c5635f74d5dc0fe90d38f1e823e36589a9b6f94d
X-GitHub-Login: jujb233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3-mixer/package.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
index 77da8795e1b0..a736c899f7f9 100644
--- a/pkgs/by-name/sd/sdl3-mixer/package.nix
+++ b/pkgs/by-name/sd/sdl3-mixer/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   ninja,
   pkg-config,
@@ -25,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3-mixer";
-  version = "3.2.4";
+  version = "3.2.6";
   __structuredAttrs = true;
 
   outputs = [
@@ -37,22 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libsdl-org";
     repo = "SDL_mixer";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-mPk6xU1/GkBtWgF8S9ttha7/PNxcBEiSxpzo6ARLC9I=";
+    hash = "sha256-a8yueiMq+nwvhgGCP2zzzYQiba1nkJMrhmpQ1BR2KKU=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2026-122328.patch";
-      url = "https://github.com/libsdl-org/SDL_mixer/commit/df966f698e18ae849bd92796a26311e79c555718.patch";
-      hash = "sha256-eeANExbIy9lzR8bSsK95nz6Pf2OobQBhFbv8Y4OMjqA=";
-    })
-    (fetchpatch {
-      name = "CVE-2026-122329.patch";
-      url = "https://github.com/libsdl-org/SDL_mixer/commit/34486847a607540ce9ef5fbe20979c7140bf8c82.patch";
-      hash = "sha256-bzeUQPwnCekstzg2Eo3EX3q8RIiO85CIJRNI3jHj8Uc=";
-    })
-  ];
-
   strictDeps = true;
   doCheck = true;
 
