From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code-router: use `nodejs` instead of `nodejs_20`
Date: Tue, 13 Jan 2026 21:44:36 +0000
Message-ID: <479833.patch.5d59c5705d1f@nixpkgs.nixlore.dev>
In-Reply-To: <479833@nixpkgs.nixlore.dev>
References: <479833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479833/commits/5d59c5705d1f00fef5a9bea05711c13d6dff0820
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code-router/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code-router/package.nix b/pkgs/by-name/cl/claude-code-router/package.nix
index 565ec094d4d4..1fd4c1903c31 100644
--- a/pkgs/by-name/cl/claude-code-router/package.nix
+++ b/pkgs/by-name/cl/claude-code-router/package.nix
@@ -3,18 +3,14 @@
   fetchFromGitHub,
   lib,
   makeBinaryWrapper,
-  nodejs_20,
-  pnpm_10,
+  nodejs,
+  pnpm,
   fetchPnpmDeps,
   pnpmConfigHook,
   versionCheckHook,
 }:
-let
-  nodejs = nodejs_20;
-  buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };
-  pnpm' = pnpm_10.override { inherit nodejs; };
-in
-buildNpmPackage' (finalAttrs: {
+
+buildNpmPackage (finalAttrs: {
   pname = "claude-code-router";
   version = "2.0.0";
 
@@ -32,15 +28,15 @@ buildNpmPackage' (finalAttrs: {
 
   npmDeps = null;
   pnpmDeps = fetchPnpmDeps {
+    inherit pnpm;
     inherit (finalAttrs) pname src;
-    pnpm = pnpm';
     fetcherVersion = 3;
     hash = "sha256-8184F3ShoC6j7nov35CSZWz2dzPFQC7Bty1iTNs1qzc=";
   };
 
   nativeBuildInputs = [
     makeBinaryWrapper
-    pnpm'
+    pnpm
   ];
 
   npmConfigHook = pnpmConfigHook;
