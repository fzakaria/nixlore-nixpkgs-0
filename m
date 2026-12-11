From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] cadzinho: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:14:34 +0000
Message-ID: <600694.patch.a2b6d585b490@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694/commits/a2b6d585b490f13cd58cfa13f7d37a90901fa465
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadzinho/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cadzinho/package.nix b/pkgs/by-name/ca/cadzinho/package.nix
index 7ffd7f6f1904..30affd16b523 100644
--- a/pkgs/by-name/ca/cadzinho/package.nix
+++ b/pkgs/by-name/ca/cadzinho/package.nix
@@ -22,9 +22,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/gui_config.c --replace-fail "/usr/share/cadzinho" "$out/share/cadzinho"
-    substituteInPlace Makefile --replace-fail "-lGLEW" "-lGLEW -lSDL2_net"
+    substituteInPlace Makefile \
+      --replace-fail "-lGLEW" "-lGLEW -lSDL2_net" \
+      --replace-fail "sdl2-config" "${lib.getExe' (lib.getDev SDL2) "sdl2-config"}"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
 
   buildInputs = [
