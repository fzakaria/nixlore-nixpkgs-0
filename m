From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: 1.30.7 -> 1.31.0
Date: Thu, 03 Dec 2026 01:05:39 +0000
Message-ID: <596872.patch.7f9b8d671426@nixpkgs.nixlore.dev>
In-Reply-To: <596872@nixpkgs.nixlore.dev>
References: <596872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596872/commits/7f9b8d67142628f216e54e9fb2c13ce34b85b760
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 04d9e0c81da6ce4b54898dbab75850b34c712a75)
---
 pkgs/by-name/po/podman-desktop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index e33ec97bab97..7a7849a02bb4 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeBinaryWrapper,
-  electron_44,
+  electron_45,
   nodejs-slim_26,
   pnpm_12,
   fetchPnpmDeps,
@@ -23,12 +23,12 @@
 let
   nodejs-slim = nodejs-slim_26;
   pnpm = pnpm_12.override { inherit nodejs-slim; };
-  electron = electron_44;
+  electron = electron_45;
   appName = "Podman Desktop";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "podman-desktop";
-  version = "1.30.7";
+  version = "1.31.0";
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (nix-update-script { extraArgs = [ "--use-github-releases" ]; })
@@ -68,14 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "podman-desktop";
     repo = "podman-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c23V64fzC4/JKYlBVrECUzj/qcG7wqKctwZq9zhp6E4=";
+    hash = "sha256-JZgVQFdCYgNbv/OHTwa9AmEvUz6AZ0EOgd6grMC3LpQ=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-uMT0tfsUXJm/QylNJ4I/5nzyEBNs6R6YqvrbdV33tcs=";
+    hash = "sha256-UuiuRKqI/Xi88SUBe+EwfiUnvU3sv2TsSez/FjfGWh4=";
   };
 
   patches = [
