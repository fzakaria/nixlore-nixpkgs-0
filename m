From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-clasp: 2.5.0 -> 3.1.3
Date: Tue, 13 Jan 2026 14:51:09 +0000
Message-ID: <479708.patch.dd29e9d512da@nixpkgs.nixlore.dev>
In-Reply-To: <479708@nixpkgs.nixlore.dev>
References: <479708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479708/commits/dd29e9d512daa03306f626a1aba4b798028598db
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/clasp/compare/v2.5.0...v3.1.3

Changelog: https://github.com/google/clasp/releases/tag/v3.1.3
---
 pkgs/by-name/go/google-clasp/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/google-clasp/package.nix b/pkgs/by-name/go/google-clasp/package.nix
index 3fd93c28c410..8c14181a2f92 100644
--- a/pkgs/by-name/go/google-clasp/package.nix
+++ b/pkgs/by-name/go/google-clasp/package.nix
@@ -2,27 +2,32 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 buildNpmPackage rec {
   pname = "clasp";
-  version = "2.5.0";
+  version = "3.1.3";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "clasp";
     tag = "v${version}";
-    hash = "sha256-Wt9caSgYNSx6yVUm3eg86GNdrheqHM5IYY8QohclHkQ=";
+    hash = "sha256-Pxt3MaDDsk/qq3NSuwG3jOoPthwrL0QelaruoC37hfA=";
   };
 
-  npmDepsHash = "sha256-iRC2iLNe/4ZP2liUDjIgyMNtlmjcXAGdSmhx3qFBjsA=";
+  patches = [
+    # https://github.com/google/clasp/pull/1112
+    (fetchpatch {
+      url = "https://github.com/google/clasp/commit/b183d4b5fbdb51f7bc2e3edadf5fd3bbff28bad1.patch";
+      hash = "sha256-lnC7DfKsV4E5guxbjZ+WfkLj5wDLYwObPtH21dmFUcc=";
+    })
+  ];
+
+  npmDepsHash = "sha256-IyFcGcT3ceoaaf2sCPriEIoWPavg+YGsvkxr1MkLj5c=";
 
   # `npm run build` tries installing clasp globally
   npmBuildScript = [ "compile" ];
-  # Remove dangling symlink of a dependency
-  postInstall = ''
-    rm $out/lib/node_modules/@google/clasp/node_modules/.bin/sshpk-{verify,sign,conv}
-  '';
 
   meta = {
     description = "Develop Apps Script Projects locally";
