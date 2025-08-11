From: =?utf-8?q?Pablo_G=C3=B3mez?= <pablogomez@pablogomez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/84] fix(opencode): ensure libstdc++.so.6 is available to subprocesses
Date: Mon, 11 Aug 2025 07:13:30 +0000
Message-ID: <432727.patch.f2dd0a1153db@nixpkgs.nixlore.dev>
In-Reply-To: <432727@nixpkgs.nixlore.dev>
References: <432727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432727/commits/f2dd0a1153dbc8c347f59b7253303677943b8d31
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap the opencode binary with makeWrapper to set LD_LIBRARY_PATH to include the C++ standard library.
This ensures that subprocesses invoked by opencode can find libstdc++.so.6 at runtime.
---
 pkgs/by-name/op/opencode/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 90868aea81f1..9581d742d8a2 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  stdenv,
   stdenvNoCC,
   buildGoModule,
   bun,
   fetchFromGitHub,
+  makeWrapper,
   models-dev,
   nix-update-script,
   testers,
@@ -109,6 +111,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     bun
+    makeWrapper
     models-dev
   ];
 
@@ -152,6 +155,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # Add runtime dependencies for libstdc++.so.6
+  postFixup = ''
+    mv $out/bin/opencode $out/bin/.opencode-unwrapped
+    makeWrapper $out/bin/.opencode-unwrapped $out/bin/opencode \
+      --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}"
+  '';
+
   passthru = {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
