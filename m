From: "Eval EXEC" <execvy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wpewebkit: add test
Date: Mon, 06 Oct 2025 11:53:01 +0000
Message-ID: <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
In-Reply-To: <449108@nixpkgs.nixlore.dev>
References: <449108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449108/commits/b37091ea4b8ab037bbdaa804c7f2bf0ad7a908ff
X-GitHub-Login: eval-exec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Eval EXEC <execvy@gmail.com>
---
 pkgs/by-name/wp/wpewebkit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
index b6447aaf3f13..e5f569deb437 100644
--- a/pkgs/by-name/wp/wpewebkit/package.nix
+++ b/pkgs/by-name/wp/wpewebkit/package.nix
@@ -50,6 +50,7 @@
   sqlite,
   stdenv,
   systemd,
+  testers,
   unifdef,
   wayland,
   wayland-protocols,
@@ -150,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_WPE_PLATFORM" true)
     (lib.cmakeBool "USE_LIBBACKTRACE" false)
   ];
-  
+
   postFixup = ''
     moveToOutput "share/doc" "$devdoc"
   '';
@@ -203,5 +204,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ eval-exec ];
     platforms = with lib.platforms; linux ++ darwin;
+    pkgConfigModules = [ "wpe-webkit-2.0" ];
   };
 })
