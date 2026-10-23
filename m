From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cf: 1.0.0-beta.18 -> 1.0.0-beta.21
Date: Fri, 23 Oct 2026 17:12:50 +0000
Message-ID: <577955.patch.1b573fb4fa10@nixpkgs.nixlore.dev>
In-Reply-To: <577955@nixpkgs.nixlore.dev>
References: <577955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577955/commits/1b573fb4fa1060798209cac10aefdd56f327399f
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cloudflare/cf/releases/tag/cf%401.0.0-beta.21

Add cacert to the functional test inputs so workerd can initialize TLS
when running local KV and D1 commands in the Nix build sandbox.

Patch workspace launchers to use Nix-provided interpreters so the Darwin
build does not run the system shell and look for sed outside the sandbox.
Allow local networking and FSEvents access in the Darwin test sandbox.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/cf/cf/package.nix | 7 ++++---
 pkgs/by-name/cf/cf/tests.nix   | 6 ++++++
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
index 9ea110a6fe7a..0c802e435a10 100644
--- a/pkgs/by-name/cf/cf/package.nix
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cf";
-  version = "1.0.0-beta.18";
+  version = "1.0.0-beta.21";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cloudflare";
     repo = "cf";
     tag = "cf@${finalAttrs.version}";
-    hash = "sha256-3AjBiAO5mlEMMyzTrq5n3gnhyI7WL8vSTIHIo0bt9ig=";
+    hash = "sha256-KlNsEzd4dxNBKUtcD8XiFLbAbOluq6PB5vB+pRcJ+mo=";
   };
 
   pnpmWorkspaces = [ "cf" ];
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     fetcherVersion = 4;
     # Avoid pnpm's macOS clone probe leaving v11/links in the dependency archive.
     pnpmInstallFlags = [ "--package-import-method=copy" ];
-    hash = "sha256-N7S2/X/5k1ae8c35K6If61V0cyFwj4TDmUkp+Ctdpes=";
+    hash = "sha256-+AIVKXMs2J62/VrwdMqqIGBjjvlXq2xAY02POQRSne0=";
   };
 
   nativeBuildInputs = [
@@ -68,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
+    patchShebangs packages/cli/node_modules/.bin
     # Generated commands are committed; the build task regenerates them online.
     pnpm --filter cf exec vp pack
     runHook postBuild
diff --git a/pkgs/by-name/cf/cf/tests.nix b/pkgs/by-name/cf/cf/tests.nix
index 638431a33d03..c1630f8da689 100644
--- a/pkgs/by-name/cf/cf/tests.nix
+++ b/pkgs/by-name/cf/cf/tests.nix
@@ -1,4 +1,5 @@
 {
+  cacert,
   cf,
   lib,
   runCommand,
@@ -8,7 +9,12 @@
 
 runCommand "cf-functional-tests"
   {
+    __darwinAllowLocalNetworking = true;
+    sandboxProfile = ''
+      (allow mach-lookup (global-name "com.apple.FSEvents"))
+    '';
     nativeBuildInputs = [
+      cacert
       nodejs
       writableTmpDirAsHomeHook
     ];
