From: "nikhilmaddirala" <nikhil.maddirala@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] openclaw: fix pnpm dependency fetch
Date: Mon, 15 Jun 2026 21:50:34 +0000
Message-ID: <532096.patch.d9bb6c6ced88@nixpkgs.nixlore.dev>
In-Reply-To: <532096@nixpkgs.nixlore.dev>
References: <532096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532096/commits/d9bb6c6ced8890201fd4b496946fb422b15e5ace
X-GitHub-Login: nikhilmaddirala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openclaw/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index dde5fd9eac42..88d43fbbb3bb 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_10,
   nodejs-slim_22,
   makeWrapper,
   versionCheckHook,
@@ -14,7 +14,12 @@
   version ? "2026.6.6",
 }:
 let
-  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_22; };
+  pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_22; };
+  # Lockfile predates pnpm 11's stricter overrides/patchedDependencies
+  # validation; strip patchedDependencies from both files for frozen install.
+  stripPatchedDeps = ''
+    sed -i '/^patchedDependencies:/,/^[^ ]/{/^patchedDependencies:/d;/^  /d;}' pnpm-lock.yaml pnpm-workspace.yaml
+  '';
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openclaw";
@@ -27,13 +32,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-sgLyNHQNnuEWZBaIxqJUz9o0x+P1EgNuLlUfy1iRunk=";
   };
 
-  pnpmDepsHash = "sha256-eADEHT4CW8ffCKwEfQjjrQ63oZQUYmRYymYQpMT8/gY=";
+  pnpmDepsHash = "sha256-VrDxGDh/AHqVzQBfUAZP1KaC1M5YBYKI+wPSyPOf65M=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 4;
+    fetcherVersion = 3;
     hash = finalAttrs.pnpmDepsHash;
+    prePnpmInstall = stripPatchedDeps;
   };
 
   buildInputs = [ rolldown ];
@@ -46,6 +52,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     installShellFiles
   ];
 
+  postPatch = stripPatchedDeps;
+
   buildPhase = ''
     runHook preBuild
 
