From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grist-core: 1.7.22 -> 1.7.23
Date: Wed, 09 Dec 2026 17:53:53 +0000
Message-ID: <599948.patch.1e6c5140e993@nixpkgs.nixlore.dev>
In-Reply-To: <599948@nixpkgs.nixlore.dev>
References: <599948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599948/commits/1e6c5140e9935b80b77de4f3c1ba212b071fb060
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sinavir <sinavir@sinavir.fr>
(cherry picked from commit 199034b400a3095000fccb252568cd9a56fad8b5)
---
 pkgs/by-name/gr/grist-core/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index c135e89644c2..a11fc71ac9b6 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -5,6 +5,7 @@
 
   fetchFromGitHub,
   fetchYarnDeps,
+  fetchpatch,
   writeScriptBin,
 
   python3,
@@ -34,8 +35,8 @@ stdenv.mkDerivation (
     enterprise = fetchGristEnterprise {
       gristSrc = finalAttrs.src;
       inherit (finalAttrs) version;
-      hash = "sha256-gwyibFVY9hq1BiTdye9cNPI8tTcUWzLilZx8P4UoTPo=";
-      offlineCacheHash = "sha256-+MOAmVobPfipN0eAufImSKKYlLzOSI3cPc0mB3SZDkM=";
+      hash = "sha256-Gr//iYXVGoOetku0PDrWgAKLnukJ6yT3PbyTBUn0hWQ=";
+      offlineCacheHash = "sha256-1NSnJN84E0iQId4db1sZDVARX9gjpacFSQpSoGRAtFA=";
     };
 
     pythonEnv = python3.withPackages (
@@ -66,19 +67,19 @@ stdenv.mkDerivation (
   in
   {
     pname = "grist-core";
-    version = "1.7.22";
+    version = "1.7.23";
     __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "gristlabs";
       repo = "grist-core";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-11kw/nNewH5fgTnMdBl3/J2WjrpGjbIdvMSFIabV58M=";
+      hash = "sha256-5kEk3MDoDtieEWCQtoNOv0z4eUYsaFGAvXk7NUj+BWk=";
     };
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${finalAttrs.src}/yarn.lock";
-      hash = "sha256-4qCYzVG5vqG92xH8e11VxF1onNK/PbsRKqvYrIBgafE=";
+      hash = "sha256-XnThqChk4aUi6/YYKAT1qT2cv9fOrrTLxuiSJwSMyqI=";
     };
 
     env = {
@@ -99,6 +100,10 @@ stdenv.mkDerivation (
       #
       # See https://github.com/gristlabs/grist-core/issues/2022 for more details
       ./0001-nixos.patch
+      (fetchpatch {
+        url = "https://github.com/gristlabs/grist-core/pull/2847.patch";
+        hash = "sha256-21Uk4dfeOrd3jnrTfGgRx7R3BZggWkxu9lCpGeYGSNU=";
+      })
     ];
 
     nativeBuildInputs = [
