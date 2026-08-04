From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: 1.28.2 -> 1.29.1 changelogs: https://github.com/podman-desktop/podman-desktop/releases/tag/v1.29.1 https://github.com/podman-desktop/podman-desktop/releases#release-v1.29.0 https://github.com/podman-desktop/podman-desktop/releases#release-v1.28.3
Date: Tue, 04 Aug 2026 11:19:01 +0000
Message-ID: <549112.patch.49a88ba5f9b1@nixpkgs.nixlore.dev>
In-Reply-To: <549112@nixpkgs.nixlore.dev>
References: <549112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549112/commits/49a88ba5f9b17c9a6b690a861ecadf76896d7b26
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman-desktop/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index db9e96ea33f4..5789f3c05719 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -3,9 +3,9 @@
   stdenv,
   fetchFromGitHub,
   makeBinaryWrapper,
-  electron_42,
-  nodejs-slim_24,
-  pnpm_10,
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
-  pnpm = pnpm_10.override { inherit nodejs-slim; };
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
@@ -68,14 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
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
