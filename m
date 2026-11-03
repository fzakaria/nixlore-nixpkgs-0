From: "Jonas Gloning" <34194370+jonasgloning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scion: add shell completions
Date: Tue, 03 Nov 2026 16:01:23 +0000
Message-ID: <582731.patch.35467af52fe0@nixpkgs.nixlore.dev>
In-Reply-To: <582731@nixpkgs.nixlore.dev>
References: <582731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582731/commits/35467af52fe09c0c36c67977ba7521926a489178
X-GitHub-Login: jonasgloning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install upstream Bash, Fish and Zsh completions.
Skip generation when the build platform cannot execute host binaries.

Assisted-by: Codex (GPT-6 Astra)
---
 pkgs/by-name/sc/scion/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
index 7dd28ad4690b..384772b8ec4e 100644
--- a/pkgs/by-name/sc/scion/package.nix
+++ b/pkgs/by-name/sc/scion/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   buildGo126Module,
   fetchFromGitHub,
+  installShellFiles,
   nix-update-script,
   nixosTests,
   ciMode ? true, # Override to false to run time-sensitive tests locally
@@ -25,6 +27,8 @@ buildGo126Module (finalAttrs: {
 
   vendorHash = "sha256-A9K2/bWYUdMA8ypSisxk4NMOavHz51FaHEaxahz+0ek=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   excludedPackages = [
     "acceptance"
     "demo"
@@ -41,6 +45,22 @@ buildGo126Module (finalAttrs: {
     mv $out/bin/control $out/bin/scion-control
     mv $out/bin/daemon $out/bin/scion-daemon
     set -e
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for cmd in \
+      ${lib.optionalString stdenv.hostPlatform.isLinux "controller"} \
+      scion \
+      scion-control \
+      scion-daemon \
+      scion-dispatcher \
+      scion-ip-gateway \
+      scion-pki \
+      scion-router; do
+      installShellCompletion --cmd "$cmd" \
+        --bash <($out/bin/$cmd completion bash) \
+        --fish <($out/bin/$cmd completion fish) \
+        --zsh <($out/bin/$cmd completion zsh)
+    done
   '';
 
   doCheck = true;
