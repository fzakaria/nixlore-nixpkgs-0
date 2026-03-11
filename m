From: =?utf-8?q?R=C3=A9mi_Dupr=C3=A9?= <remi@dupre.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dstask: add shell completion support
Date: Wed, 11 Mar 2026 10:07:04 +0000
Message-ID: <498792.patch.1c3fbfd07131@nixpkgs.nixlore.dev>
In-Reply-To: <498792@nixpkgs.nixlore.dev>
References: <498792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498792/commits/1c3fbfd0713120c5a39479569a60003f11e3b4d9
X-GitHub-Login: remi-dupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dstask/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
index 527df6306f3f..b808e6e036da 100644
--- a/pkgs/by-name/ds/dstask/package.nix
+++ b/pkgs/by-name/ds/dstask/package.nix
@@ -1,13 +1,19 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "dstask";
   version = "1.0.1";
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   src = fetchFromGitHub {
     owner = "naggie";
     repo = "dstask";
@@ -24,6 +30,13 @@ buildGoModule (finalAttrs: {
 
   doCheck = false;
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dstask \
+      --bash <($out/bin/dstask bash-completion) \
+      --fish <($out/bin/dstask fish-completion) \
+      --zsh <($out/bin/dstask zsh-completion)
+  '';
+
   # The ldflags reduce the executable size by stripping some debug stuff.
   # The other variables are set so that the output of dstask version shows the
   # git ref and the release version from github.
