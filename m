From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gjs: skip gtk tests without doCheck
Date: Fri, 19 Dec 2025 14:22:00 +0000
Message-ID: <472400.patch.b4821b1eaa21@nixpkgs.nixlore.dev>
In-Reply-To: <472400@nixpkgs.nixlore.dev>
References: <472400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472400/commits/b4821b1eaa219bef990f3c9ef64114194300506b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gj/gjs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 5cc44ea7c8d6..8d605218332a 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -104,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     (lib.mesonOption "installed_test_prefix" (placeholder "installedTests"))
+    (lib.mesonBool "skip_gtk_tests" (!finalAttrs.doCheck))
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isMusl) [
     (lib.mesonEnable "profiler" false)
