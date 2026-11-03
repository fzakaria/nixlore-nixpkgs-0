From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] podman-desktop: 1.28.2 -> 1.29.1
Date: Tue, 03 Nov 2026 01:00:20 +0000
Message-ID: <582495.patch.5321897f5fe4@nixpkgs.nixlore.dev>
In-Reply-To: <582495@nixpkgs.nixlore.dev>
References: <582495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582495/commits/5321897f5fe42bd896754cdb251f720b8e245334
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelogs:
https://github.com/podman-desktop/podman-desktop/releases/tag/v1.29.1
https://github.com/podman-desktop/podman-desktop/releases#release-v1.29.0
https://github.com/podman-desktop/podman-desktop/releases#release-v1.28.3

(cherry picked from commit 49a88ba5f9b17c9a6b690a861ecadf76896d7b26)
---
 pkgs/by-name/po/podman-desktop/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index fc73bd271a7f..d08a5c386507 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -3,9 +3,9 @@
   stdenv,
   fetchFromGitHub,
   makeBinaryWrapper,
-  electron_42,
-  nodejs-slim_24,
-  pnpm_10_latest,
+  electron_43,
+  nodejs-slim_26,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   darwin,
@@ -21,14 +21,14 @@
 }:
 
 let
-  nodejs-slim = nodejs-slim_24;
-  pnpm = pnpm_10_latest.override { inherit nodejs-slim; };
-  electron = electron_42;
+  nodejs-slim = nodejs-slim_26;
+  pnpm = pnpm_11.override { inherit nodejs-slim; };
+  electron = electron_43;
   appName = "Podman Desktop";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "podman-desktop";
-  version = "1.28.2";
+  version = "1.29.1";
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (nix-update-script { })
@@ -72,14 +72,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "podman-desktop";
     repo = "podman-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8pp1lxWduKZuxDXmq3GQQ7w10PUC9wR667gO6u9OhSI=";
+    hash = "sha256-yAGwXY1MxjIS4ChK/YUHSjysFFKlsPmdxysTW7y7DlA=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 3;
-    hash = "sha256-llkgy+JDJRxTZXxXHxza3RKdACU/Yd9xiGJ5CyptXpY=";
+    fetcherVersion = 4;
+    hash = "sha256-W5Hl/6sMfpHsf6OZ+u9nP0FN1U0Mv3c30j5cABWBS9A=";
   };
 
   patches = [
