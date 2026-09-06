From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pfetch: use `finalAttrs` pattern
Date: Sun, 06 Sep 2026 18:42:36 +0000
Message-ID: <560636.patch.4718cfb0447e@nixpkgs.nixlore.dev>
In-Reply-To: <560636@nixpkgs.nixlore.dev>
References: <560636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560636/commits/4718cfb0447e8c3ba5413275dcbcc1faaa2b9646
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f5c0d4c794c3ff4ed1dffd2f5d3d9c4e5e06450)
---
 pkgs/by-name/pf/pfetch/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pf/pfetch/package.nix b/pkgs/by-name/pf/pfetch/package.nix
index 9be219f4eb87..8a214851da80 100644
--- a/pkgs/by-name/pf/pfetch/package.nix
+++ b/pkgs/by-name/pf/pfetch/package.nix
@@ -2,25 +2,30 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   versionCheckHook,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pfetch";
   version = "1.11.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Un1q32";
     repo = "pfetch";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-QxHbk27A45awUqLGS/HZmOLOi0sQ1DVfwCFhyOlSCKk=";
   };
 
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 -t $out/bin pfetch
+
+    runHook postInstall
   '';
 
   nativeInstallCheckInputs = [
@@ -29,13 +34,13 @@ stdenvNoCC.mkDerivation rec {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
     description = "Pretty system information tool written in POSIX sh";
     homepage = "https://github.com/Un1q32/pfetch";
-    changelog = "https://github.com/Un1q32/pfetch/releases/tag/${version}";
+    changelog = "https://github.com/Un1q32/pfetch/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
@@ -44,4 +49,4 @@ stdenvNoCC.mkDerivation rec {
     ];
     mainProgram = "pfetch";
   };
-}
+})
