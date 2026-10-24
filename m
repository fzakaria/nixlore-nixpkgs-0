From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awk-language-server: fix cross compilation
Date: Sat, 24 Oct 2026 21:38:04 +0000
Message-ID: <578516.patch.84f4bf74f63e@nixpkgs.nixlore.dev>
In-Reply-To: <578516@nixpkgs.nixlore.dev>
References: <578516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578516/commits/84f4bf74f63e04888a91f16eaa7ef25943c1db78
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/by-name/aw/awk-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awk-language-server/package.nix b/pkgs/by-name/aw/awk-language-server/package.nix
index d0c861ef3ade..2f675c2de2b6 100644
--- a/pkgs/by-name/aw/awk-language-server/package.nix
+++ b/pkgs/by-name/aw/awk-language-server/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  jq,
+  buildPackages,
   fetchYarnDeps,
 
   yarnConfigHook,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
       sed -i 's|\./|./server/|' $out/server/package.json
 
       # combine both package.json files
-      ${lib.getExe jq} -s '.[0] * .[1]' \
+      ${lib.getExe buildPackages.jq} -s '.[0] * .[1]' \
         $out/server/package.json \
         $out/package.json \
         > package.json
