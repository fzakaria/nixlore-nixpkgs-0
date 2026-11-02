From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paseo: upgrade nodejs to v26
Date: Mon, 02 Nov 2026 02:45:43 +0000
Message-ID: <582064.patch.6a95e294dbf4@nixpkgs.nixlore.dev>
In-Reply-To: <582064@nixpkgs.nixlore.dev>
References: <582064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582064/commits/6a95e294dbf482f47a2757143ec1b3ebb09608ae
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol high in omp/18.14.0
---
 pkgs/by-name/pa/paseo/desktop.nix | 2 ++
 pkgs/by-name/pa/paseo/package.nix | 8 +++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/desktop.nix b/pkgs/by-name/pa/paseo/desktop.nix
index b5b249d65abe..ed5dbf2fb262 100644
--- a/pkgs/by-name/pa/paseo/desktop.nix
+++ b/pkgs/by-name/pa/paseo/desktop.nix
@@ -2,6 +2,7 @@
   meta,
   nodejs,
   npmDeps,
+  npmDepsFetcherVersion,
   src,
   version,
 
@@ -27,6 +28,7 @@ buildNpmPackage {
     src
     nodejs
     npmDeps
+    npmDepsFetcherVersion
     ;
 
   __structuredAttrs = true;
diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 1c65426d59bb..39881dba0faa 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -7,7 +7,7 @@
   libuv,
   makeWrapper,
   nix-update-script,
-  nodejs_22,
+  nodejs_26,
   python3,
   stdenv,
 }:
@@ -26,9 +26,10 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-gtmTf6gbCczT18jk4ZYrNhcW3b6it1yVCnvZqa6gOsA=";
   };
 
-  nodejs = nodejs_22;
+  nodejs = nodejs_26;
 
-  npmDepsHash = "sha256-6C4Rjh0mRVrC9akBVGK0NZaCaLJhwKObT7HrgPmcvyw=";
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-uIw3h6ObE0ojmKDFzZlNJjGyxHUPYXN0xKLjlcrrIws=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
@@ -107,6 +108,7 @@ buildNpmPackage (finalAttrs: {
         meta
         nodejs
         npmDeps
+        npmDepsFetcherVersion
         src
         version
         ;
