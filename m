From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkl: add shell completion
Date: Thu, 25 Dec 2025 06:45:01 +0000
Message-ID: <474019.patch.1817cd5d1b1b@nixpkgs.nixlore.dev>
In-Reply-To: <474019@nixpkgs.nixlore.dev>
References: <474019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474019/commits/1817cd5d1b1bf3d201577dae4174669e1358558f
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkl/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
index 9846881b4a85..af961ce14aef 100644
--- a/pkgs/by-name/pk/pkl/package.nix
+++ b/pkgs/by-name/pk/pkl/package.nix
@@ -8,6 +8,7 @@
   nix-update-script,
   replaceVars,
   makeWrapper,
+  installShellFiles,
 }:
 let
   jdk = temurin-bin-21;
@@ -43,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     jdk
     kotlinOverlay
     makeWrapper
+    installShellFiles
   ];
 
   mitmCache = gradle.fetchDeps {
@@ -81,6 +83,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${lib.getExe jdk} $out/bin/pkl --add-flags "-jar $out/opt/pkl/jpkl.jar"
 
+    ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd pkl \
+        --bash <($out/bin/pkl shell-completion bash) \
+        --zsh <($out/bin/pkl shell-completion zsh) \
+        --fish <($out/bin/pkl shell-completion fish)
+    ''}
+
     runHook postInstall
   '';
 
