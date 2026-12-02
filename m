From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] openrefine: unbreak on darwin
Date: Wed, 02 Dec 2026 04:03:23 +0000
Message-ID: <596411.patch.24dbab0e9e85@nixpkgs.nixlore.dev>
In-Reply-To: <596411@nixpkgs.nixlore.dev>
References: <596411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596411/commits/24dbab0e9e85d0619bb60822106fe7c3026d32ab
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/op/openrefine/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openrefine/package.nix b/pkgs/by-name/op/openrefine/package.nix
index ab0a43d86cd3..f2ad7015c8c0 100644
--- a/pkgs/by-name/op/openrefine/package.nix
+++ b/pkgs/by-name/op/openrefine/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildNpmPackage,
   curl,
@@ -138,7 +137,6 @@ maven.buildMavenPackage rec {
       fromSource
       binaryBytecode # maven dependencies
     ];
-    broken = stdenv.hostPlatform.isDarwin; # builds, doesn't run
     mainProgram = "refine";
   };
 }
