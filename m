From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agdaPackages: enable parallel builds on supported versions
Date: Fri, 23 Oct 2026 14:17:42 +0000
Message-ID: <577892.patch.4ef4be0cd1fa@nixpkgs.nixlore.dev>
In-Reply-To: <577892@nixpkgs.nixlore.dev>
References: <577892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577892/commits/4ef4be0cd1fa0a4b59c773a83731fcc2d21c5307
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both Mikan and the upcoming Agda 2.9.0 release support parallel builds with `-j`.
---
 pkgs/build-support/agda/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index 7bae65728e6f..8563aeb5e2a3 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -31,6 +31,7 @@ let
     ;
 
   isMikan = Agda.meta.mainProgram == "mikan";
+  supportsParallel = isMikan || lib.versionAtLeast Agda.version "2.9.0";
 
   mkLibraryFile =
     pkgs:
@@ -147,7 +148,7 @@ let
         else
           ''
             runHook preBuild
-            ${lib.getExe agdaWithPkgs} --build-library
+            ${lib.getExe agdaWithPkgs} --build-library${optionalString supportsParallel " -j$NIX_BUILD_CORES"}
             runHook postBuild
           '';
 
