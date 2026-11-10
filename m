From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] woodpecker: 3.19.0 -> 3.20.1
Date: Tue, 10 Nov 2026 17:28:11 +0000
Message-ID: <586270.patch.e324060a1d34@nixpkgs.nixlore.dev>
In-Reply-To: <586270@nixpkgs.nixlore.dev>
References: <586270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586270/commits/e324060a1d34385647ca2fb0795133e198618a10
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/woodpecker-ci/woodpecker/compare/v3.19.0...v3.20.1

Changelog: https://github.com/woodpecker-ci/woodpecker/blob/v3.20.1/CHANGELOG.md
---
 .../tools/continuous-integration/woodpecker/common.nix    | 8 ++++----
 .../tools/continuous-integration/woodpecker/webui.nix     | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index 8274b0a3d29a..4800a8e50616 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -1,8 +1,8 @@
 { lib, fetchFromGitHub }:
 let
-  version = "3.19.0";
-  vendorHash = "sha256-Q9ZhHBRmBsmTMbSLyipB3NH3u1QEFEXXWB+oF7wjXG4=";
-  nodeModulesHash = "sha256-dwcyWe+5TUjqpSmQcnXColNO9x/pRTGH2l60wrDcsrU=";
+  version = "3.20.1";
+  vendorHash = "sha256-FUHqdjuOv+ojg686YfQ6YdAdXivYvHOW0iM4h5I4Wdc=";
+  nodeModulesHash = "sha256-x0hwU8hlUMQ1AH9dz0G1sKoXYLSMKI8wNq7hE0CrJ+M=";
 in
 {
   inherit version vendorHash nodeModulesHash;
@@ -11,7 +11,7 @@ in
     owner = "woodpecker-ci";
     repo = "woodpecker";
     tag = "v${version}";
-    hash = "sha256-KSw0hK0NAEB7Q9ycgCQ2B3X41qEn+kkc/o359IGCLyA=";
+    hash = "sha256-vGAgZKz0zWS+xXid2uJUjbLnCB40TTg2KRT3cuWAR6Y=";
   };
 
   postInstall = ''
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/webui.nix b/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
index a2e13d290477..e749dde092cc 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
@@ -4,12 +4,12 @@
   nodejs,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_12,
 }:
 let
   common = callPackage ./common.nix { };
 
-  pnpm = pnpm_11;
+  pnpm = pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "woodpecker-webui";
