From: "Nicole Venner" <nvenner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] emissary: swap out program wrapper for pre-install patchElf
Date: Tue, 14 Apr 2026 17:18:55 +0000
Message-ID: <510027.patch.d38f02dd8909@nixpkgs.nixlore.dev>
In-Reply-To: <510027@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027/commits/d38f02dd890957a4e5546002263d30151c04496b
X-GitHub-Login: cappuccinocosmico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emissary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
index ce0de42e1125..0b94d36bd8a7 100644
--- a/pkgs/by-name/em/emissary/package.nix
+++ b/pkgs/by-name/em/emissary/package.nix
@@ -42,9 +42,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  postInstall = lib.optionalString stdenv.targetPlatform.isLinux ''
-    wrapProgram $out/bin/emissary-cli \
-      --prefix LD_LIBRARY_PATH : ${
+  postFixup = lib.optionalString stdenv.targetPlatform.isLinux ''
+    patchelf $out/bin/${finalAttrs.meta.mainProgram} \
+      --add-rpath ${
         lib.makeLibraryPath [
           wayland
           libxkbcommon
