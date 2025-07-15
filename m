From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: generate completions when cross compiling (and possible)
Date: Tue, 15 Jul 2025 02:25:43 +0000
Message-ID: <425270.patch.b7e3dedd717e@nixpkgs.nixlore.dev>
In-Reply-To: <425270@nixpkgs.nixlore.dev>
References: <425270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425270/commits/b7e3dedd717e15ab0b9176206c2e76dc43dad603
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also don't use `$pname`
---
 pkgs/by-name/ni/niri/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index 5aa083245bc9..3f3d613a3ce0 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildPackages,
   dbus,
   eudev,
   fetchFromGitHub,
@@ -82,6 +83,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildNoDefaultFeatures = true;
 
   postInstall =
+    let
+      niri = "${stdenv.hostPlatform.emulator buildPackages} ${placeholder "out"}/bin/niri";
+    in
+
     ''
       install -Dm0644 README.md resources/default-config.kdl -t $doc/share/doc/niri
       mv wiki $doc/share/doc/niri/wiki
@@ -100,11 +105,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     + lib.optionalString withDinit ''
       install -Dm0644 resources/dinit/niri{-shutdown,} -t $out/lib/dinit.d/user
     ''
-    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd $pname \
-        --bash <($out/bin/niri completions bash) \
-        --fish <($out/bin/niri completions fish) \
-        --zsh <($out/bin/niri completions zsh)
+    + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+      installShellCompletion --cmd niri \
+        --bash <(${niri} completions bash) \
+        --fish <(${niri} completions fish) \
+        --zsh <(${niri} completions zsh)
     '';
 
   env = {
