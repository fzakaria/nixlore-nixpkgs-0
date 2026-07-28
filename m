From: "Tim Dortmann" <git@tdortman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vencord: 1.14.15 -> 1.15.0
Date: Tue, 28 Jul 2026 10:02:42 +0000
Message-ID: <546611.patch.11bedb6f9648@nixpkgs.nixlore.dev>
In-Reply-To: <546611@nixpkgs.nixlore.dev>
References: <546611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546611/commits/11bedb6f9648b4b2076614c84c8318bbf823e504
X-GitHub-Login: tdortman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Vendicated/Vencord/compare/v1.14.15...v1.15.0
---
 pkgs/by-name/ve/vencord/fix-deps.patch | 12 ++++++------
 pkgs/by-name/ve/vencord/package.nix    | 12 ++++++------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/fix-deps.patch b/pkgs/by-name/ve/vencord/fix-deps.patch
index 52f8f59e56aa..468b00e4097c 100644
--- a/pkgs/by-name/ve/vencord/fix-deps.patch
+++ b/pkgs/by-name/ve/vencord/fix-deps.patch
@@ -1,15 +1,15 @@
 diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
-index 92c50e4e..67a306eb 100644
+index ddf8750c..655c9a7d 100644
 --- a/pnpm-lock.yaml
 +++ b/pnpm-lock.yaml
-@@ -162,8 +162,8 @@ importers:
-         specifier: ^22.13.4
-         version: 22.13.13
+@@ -160,8 +160,8 @@ importers:
+         specifier: ^26.0.1
+         version: 26.0.1
        '@types/react':
 -        specifier: 18.3.1
 -        version: 18.3.1
-+        specifier: 19.0.12
-+        version: 19.0.12
++        specifier: 19.1.0
++        version: 19.1.0
        '@types/react-dom':
          specifier: 18.3.1
          version: 18.3.1
diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 6e9298bb6d95..c41b0998d002 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -6,7 +6,7 @@
   lib,
   nix-update,
   nodejs,
-  pnpm_10,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   stdenv,
@@ -18,24 +18,24 @@
   buildWebExtension ? false,
 }:
 let
-  pnpm = pnpm_10;
+  pnpm = pnpm_11;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
-  version = "1.14.15";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "Vendicated";
     repo = "Vencord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jQeLZa1rpKDkzWSpAqOa8snGRKLpv9xf9cwJ6hUwMzA=";
+    hash = "sha256-z3EY/nc9pHPjuMteY8ubYM3sqgjASznEG6B1U4mNCU4=";
   };
 
   patches = [ ./fix-deps.patch ];
 
   postPatch = ''
     substituteInPlace packages/vencord-types/package.json \
-      --replace-fail '"@types/react": "18.3.1"' '"@types/react": "19.0.12"'
+      --replace-fail '"@types/react": "18.3.1"' '"@types/react": "19.1.0"'
   '';
 
   pnpmDeps = fetchPnpmDeps {
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-pm5f6bGm07pzNCqpDHRyKFnuX2ZTE5w9BtJu5xXPHiI=";
+    hash = "sha256-JmTSfUVHsMG0TcOwXkZWinRxpONZagtwKzESd8Q4LlQ=";
   };
 
   nativeBuildInputs = [
