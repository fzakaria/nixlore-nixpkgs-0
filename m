From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] jsign: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:37 +0000
Message-ID: <581956.patch.29cf888de499@nixpkgs.nixlore.dev>
In-Reply-To: <581956@nixpkgs.nixlore.dev>
References: <581956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581956/commits/29cf888de499f747694c1c23a7cf91aec7c492f5
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsign/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/js/jsign/package.nix b/pkgs/by-name/js/jsign/package.nix
index fa3dffe7303d..49c2a3cbf0fa 100644
--- a/pkgs/by-name/js/jsign/package.nix
+++ b/pkgs/by-name/js/jsign/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   fetchFromGitHub,
   fetchpatch2,
@@ -61,7 +60,5 @@ maven.buildMavenPackage rec {
       johnazoidberg
     ];
     mainProgram = "jsign";
-    # Build doesn't work, upstream says running the .jar is supported on darwin though
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
