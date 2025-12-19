From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gjs: refactor meson flags
Date: Fri, 19 Dec 2025 14:21:59 +0000
Message-ID: <472400.patch.8849d5f43ce0@nixpkgs.nixlore.dev>
In-Reply-To: <472400@nixpkgs.nixlore.dev>
References: <472400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472400/commits/8849d5f43ce0315456a494ff090266297811623d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gj/gjs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 4bbf18f7732c..5cc44ea7c8d6 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -103,10 +103,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
+    (lib.mesonOption "installed_test_prefix" (placeholder "installedTests"))
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isMusl) [
-    "-Dprofiler=disabled"
+    (lib.mesonEnable "profiler" false)
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
