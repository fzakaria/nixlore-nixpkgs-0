From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: 1.29.3 -> 1.30.5
Date: Sat, 17 Oct 2026 06:31:15 +0000
Message-ID: <575144.patch.ac0bf59d2285@nixpkgs.nixlore.dev>
In-Reply-To: <575144@nixpkgs.nixlore.dev>
References: <575144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575144/commits/ac0bf59d2285ff83cdf39ed0ee6dc4612ea81df4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman-desktop/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 11432d1c8e9a..5a98ec408c26 100644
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
+  version = "1.30.5";
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (nix-update-script { extraArgs = [ "--use-github-releases" ]; })
@@ -68,14 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "podman-desktop";
     repo = "podman-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7fyRrO4qd4sxsVtVuACZUgOzDVC5vGYQi39a+gTCPsM=";
+    hash = "sha256-iQe3HU31iEDwbZbnhQypvvqiGXnF4yFG+4NWlVZVlkE=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-W5Hl/6sMfpHsf6OZ+u9nP0FN1U0Mv3c30j5cABWBS9A=";
+    hash = "sha256-uMT0tfsUXJm/QylNJ4I/5nzyEBNs6R6YqvrbdV33tcs=";
   };
 
   patches = [
