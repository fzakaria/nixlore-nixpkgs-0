From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/42] jsign: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:06 +0000
Message-ID: <581583.patch.5010e9fddce3@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/5010e9fddce34c62e26ef58d40b03c654e015fa5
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
