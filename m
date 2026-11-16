From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zellij-unwrapped: install desktop integration files
Date: Mon, 16 Nov 2026 10:53:45 +0000
Message-ID: <588966.patch.31d339880927@nixpkgs.nixlore.dev>
In-Reply-To: <588966@nixpkgs.nixlore.dev>
References: <588966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588966/commits/31d339880927701589f90f56a08a0f622bf9c378
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-astra)
---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 22 ++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index 4a9785c068f3..abcc2f0fde3f 100644
--- a/pkgs/by-name/ze/zellij-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zellij-unwrapped/package.nix
@@ -81,12 +81,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd zellij \
-      --bash <($out/bin/zellij setup --generate-completion bash) \
-      --fish <($out/bin/zellij setup --generate-completion fish) \
-      --zsh <($out/bin/zellij setup --generate-completion zsh)
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 assets/dev.zellij.Zellij.desktop -t $out/share/applications
+      install -Dm644 assets/dev.zellij.Zellij.metainfo.xml -t $out/share/metainfo
+
+      for size in 128 256 512 1024; do
+        install -Dm644 zellij-utils/assets/icons/logo$size.png \
+          $out/share/icons/hicolor/''${size}x''${size}/apps/dev.zellij.Zellij.png
+      done
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd zellij \
+        --bash <($out/bin/zellij setup --generate-completion bash) \
+        --fish <($out/bin/zellij setup --generate-completion fish) \
+        --zsh <($out/bin/zellij setup --generate-completion zsh)
+    '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     # winit/glutin and system font discovery load these libraries with dlopen.
