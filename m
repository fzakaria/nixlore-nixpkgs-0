From: "N4CH72HR3R" <n4ch7@n3831.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impala: add meta.mainProgram
Date: Sun, 25 Jan 2026 07:32:22 +0000
Message-ID: <483572.patch.81a800cd5afe@nixpkgs.nixlore.dev>
In-Reply-To: <483572@nixpkgs.nixlore.dev>
References: <483572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483572/commits/81a800cd5afee4181f05331b5a872bb3bd23308a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e3d2c1b0b770a06f16bdb9f6f816ad889bac6cb)
---
 pkgs/by-name/im/impala/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/impala/package.nix b/pkgs/by-name/im/impala/package.nix
index e12c476fb83d..71f0c761f092 100644
--- a/pkgs/by-name/im/impala/package.nix
+++ b/pkgs/by-name/im/impala/package.nix
@@ -3,14 +3,14 @@
   rustPlatform,
   fetchFromGitHub,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "impala";
   version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "pythops";
     repo = "impala";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-FU/8g2zTTHm3Sdbxt9761Z+a0zaJMdAMdHrJIwjUrYs=";
   };
 
@@ -25,5 +25,6 @@ rustPlatform.buildRustPackage rec {
       nydragon
       bridgesense
     ];
+    mainProgram = "impala";
   };
-}
+})
