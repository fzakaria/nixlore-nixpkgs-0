From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3-mixer: fix CVE-2026-12232{8,9}
Date: Sat, 07 Nov 2026 13:36:07 +0000
Message-ID: <584488.patch.fb3f9ac26ac0@nixpkgs.nixlore.dev>
In-Reply-To: <584488@nixpkgs.nixlore.dev>
References: <584488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584488/commits/fb3f9ac26ac0376b26c300cd7d35993eef050bf0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-122328 and CVE-2026-122329 by fetching the relevant upstream patches
Closes #584453 (does need backport)

(cherry picked from commit b00755d9530b2010d33d7e07e12739ae53fb6494)
---
 pkgs/by-name/sd/sdl3-mixer/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
index ab8fcdb6f393..77da8795e1b0 100644
--- a/pkgs/by-name/sd/sdl3-mixer/package.nix
+++ b/pkgs/by-name/sd/sdl3-mixer/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   pkg-config,
@@ -39,6 +40,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mPk6xU1/GkBtWgF8S9ttha7/PNxcBEiSxpzo6ARLC9I=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-122328.patch";
+      url = "https://github.com/libsdl-org/SDL_mixer/commit/df966f698e18ae849bd92796a26311e79c555718.patch";
+      hash = "sha256-eeANExbIy9lzR8bSsK95nz6Pf2OobQBhFbv8Y4OMjqA=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-122329.patch";
+      url = "https://github.com/libsdl-org/SDL_mixer/commit/34486847a607540ce9ef5fbe20979c7140bf8c82.patch";
+      hash = "sha256-bzeUQPwnCekstzg2Eo3EX3q8RIiO85CIJRNI3jHj8Uc=";
+    })
+  ];
+
   strictDeps = true;
   doCheck = true;
 
