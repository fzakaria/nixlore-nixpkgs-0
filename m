From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libburn: 1.5.6 -> 1.5.8
Date: Mon, 01 Jun 2026 19:58:45 +0000
Message-ID: <526848.patch.0ead2752964a@nixpkgs.nixlore.dev>
In-Reply-To: <526848@nixpkgs.nixlore.dev>
References: <526848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526848/commits/0ead2752964a6ab63ba02bf3314b2dde96ab0f84
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://dev.lovelyhq.com/libburnia/libburn/src/tag/release-1.5.8/ChangeLog
---
 pkgs/by-name/li/libburn/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libburn/package.nix b/pkgs/by-name/li/libburn/package.nix
index 6741cb3e0925..4c16729940a9 100644
--- a/pkgs/by-name/li/libburn/package.nix
+++ b/pkgs/by-name/li/libburn/package.nix
@@ -2,32 +2,22 @@
   lib,
   stdenv,
   fetchFromGitea,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libburn";
-  version = "1.5.6";
+  version = "1.5.8";
 
   src = fetchFromGitea {
     domain = "dev.lovelyhq.com";
     owner = "libburnia";
     repo = "libburn";
     rev = "release-${finalAttrs.version}";
-    hash = "sha256-Xo45X4374FXvlrJ4Q0PahYvuWXO0k3N0ke0mbURYt54=";
+    hash = "sha256-W/9dUUQGB1V76G9YshNjJcrptAuVVcsXiM5ZQ9Q50Xs=";
   };
 
-  patches = [
-    # Fix the build against C23 compilers (like gcc-15):
-    (fetchpatch {
-      name = "c23.patch";
-      url = "https://dev.lovelyhq.com/libburnia/libburn/commit/d537f9dd35282df834a311ead5f113af67d223b3.patch";
-      hash = "sha256-aouU/6AchLhzMzvkVvUnFHWfebYTrkEJ6P3fF5pvE9M=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
