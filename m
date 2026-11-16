From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zellij-unwrapped: add missing runtime libs
Date: Mon, 16 Nov 2026 10:53:44 +0000
Message-ID: <588966.patch.b5429809259d@nixpkgs.nixlore.dev>
In-Reply-To: <588966@nixpkgs.nixlore.dev>
References: <588966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588966/commits/b5429809259d568cf9867c131c6153230fe27e6e
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 22 ++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index 864c2e7a5599..4a9785c068f3 100644
--- a/pkgs/by-name/ze/zellij-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zellij-unwrapped/package.nix
@@ -3,12 +3,19 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  fontconfig,
   installShellFiles,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  libxkbcommon,
   pkg-config,
   curl,
   libssh2,
   openssl,
   sqlite,
+  wayland,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
@@ -81,6 +88,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/zellij setup --generate-completion zsh)
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # winit/glutin and system font discovery load these libraries with dlopen.
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        fontconfig
+        libGL
+        libx11
+        libxcursor
+        libxi
+        libxkbcommon
+        wayland
+      ]
+    } $out/bin/zellij
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
