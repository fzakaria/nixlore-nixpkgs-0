From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] tailscale{,-gitops-pusher,-nginx-auth}: 1.102.5 -> 1.104.1
Date: Wed, 28 Oct 2026 12:56:16 +0000
Message-ID: <580040.patch.9710498a340d@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/9710498a340dedc9051053cc1c6b1287aaa591b0
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://tailscale.com/changelog
Diff: https://github.com/tailscale/tailscale/compare/v1.102.5...v1.104.1

go.mod now requires Go >= 1.27.1, so build with buildGo127Module.

New tests in misc/git_hook/githook build a scratch repository, so
provide git for the check phase. Skip the new TestExitCodePassthrough
for the same reason as TestSSH: it drives the system ssh client into
the build user's login shell.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 6daacfdb22539178b36acc2043ff258ad802772e)
---
 .../ta/tailscale-gitops-pusher/package.nix    |  4 ++--
 .../ta/tailscale-nginx-auth/package.nix       |  4 ++--
 pkgs/by-name/ta/tailscale/package.nix         | 19 +++++++++++++------
 3 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
index e8821359fff2..f1b8bb1b3471 100644
--- a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
+++ b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
   tailscale,
-  buildGoModule,
+  buildGo127Module,
 }:
 
-buildGoModule {
+buildGo127Module {
   pname = "tailscale-gitops-pusher";
   inherit (tailscale) version;
 
diff --git a/pkgs/by-name/ta/tailscale-nginx-auth/package.nix b/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
index bdfc03cd8a68..c7ae3295f700 100644
--- a/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
+++ b/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   tailscale,
 }:
 
-buildGoModule {
+buildGo127Module {
   pname = "tailscale-nginx-auth";
   inherit (tailscale) version src vendorHash;
 
diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 6214f9774b59..5813a86844e4 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
 
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
 
   makeWrapper,
@@ -15,6 +15,8 @@
   procps,
   # runtime tooling - darwin
   lsof,
+  # check phase tooling
+  gitMinimal,
   # check phase tooling - darwin
   unixtools,
 
@@ -22,9 +24,9 @@
   tailscale-nginx-auth,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "tailscale";
-  version = "1.102.5";
+  version = "1.104.1";
 
   outputs = [
     "out"
@@ -35,17 +37,21 @@ buildGoModule (finalAttrs: {
     owner = "tailscale";
     repo = "tailscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gm5NN4IqR7epks8WjncQBsPYaPsH+ooXporzpuCEac0=";
+    hash = "sha256-f80GVxstQrr8ENP1bseoIpLflQ+QYEisDF8PHzTs7Lg=";
   };
 
-  vendorHash = "sha256-amKkUPszyhG4N5ZtrB01swBACYq76raSS+SQRneLmwc=";
+  vendorHash = "sha256-f9abuyk1qvVr6MPpfmHay6p/U/+8flm1SBmHGjZa1aU=";
 
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
   ];
 
-  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+  nativeCheckInputs = [
+    # misc/git_hook/githook tests create a scratch repository
+    gitMinimal
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     unixtools.netstat
   ];
 
@@ -118,6 +124,7 @@ buildGoModule (finalAttrs: {
         # launches an ssh server which works when provided openssh
         # also requires executing commands but nixbld user has /noshell
         "TestSSH" # ssh/tailssh
+        "TestExitCodePassthrough" # ssh/tailssh
         # wants users alice & ubuntu
         "TestMultipleRecorders" # ssh/tailssh
         "TestSSHAuthFlow" # ssh/tailssh
