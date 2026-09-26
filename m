From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: 1.29.3 -> 1.30.0
Date: Sat, 26 Sep 2026 01:12:24 +0000
Message-ID: <567024.patch.c1a3ce1d5d8d@nixpkgs.nixlore.dev>
In-Reply-To: <567024@nixpkgs.nixlore.dev>
References: <567024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567024/commits/c1a3ce1d5d8dac386b53f07620bacff09bd979b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman-desktop/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 052d934c2a54..9adffa6d9185 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -3,9 +3,9 @@
   stdenv,
   fetchFromGitHub,
   makeBinaryWrapper,
-  electron_43,
+  electron_44,
   nodejs-slim_26,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   darwin,
@@ -22,13 +22,13 @@
 
 let
   nodejs-slim = nodejs-slim_26;
-  pnpm = pnpm_11.override { inherit nodejs-slim; };
-  electron = electron_43;
+  pnpm = pnpm_12.override { inherit nodejs-slim; };
+  electron = electron_44;
   appName = "Podman Desktop";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "podman-desktop";
-  version = "1.29.3";
+  version = "1.30.0";
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (nix-update-script { })
@@ -68,14 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "podman-desktop";
     repo = "podman-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7fyRrO4qd4sxsVtVuACZUgOzDVC5vGYQi39a+gTCPsM=";
+    hash = "sha256-sf9IwQQLE6Rsr4shqq83VmiR8/J7vW3eefsQ9lc0/7Q=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-W5Hl/6sMfpHsf6OZ+u9nP0FN1U0Mv3c30j5cABWBS9A=";
+    hash = "sha256-uMT0tfsUXJm/QylNJ4I/5nzyEBNs6R6YqvrbdV33tcs=";
   };
 
   patches = [
