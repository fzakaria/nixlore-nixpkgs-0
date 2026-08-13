From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhash: fix cross-compilation to windows
Date: Thu, 13 Aug 2026 23:52:29 +0000
Message-ID: <552477.patch.33bba33e4cbc@nixpkgs.nixlore.dev>
In-Reply-To: <552477@nixpkgs.nixlore.dev>
References: <552477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552477/commits/33bba33e4cbc449fb9a2169f1100ffe7e568450a
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the upstream build files attempted to install
a symlink to the non-existent-on-Windows .so. Disable that
on Windows.

Co-authored-by: vypxl <thomas@vypxl.io>
---
 pkgs/by-name/rh/rhash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rh/rhash/package.nix b/pkgs/by-name/rh/rhash/package.nix
index e8ef05814fee..e15a9f66735e 100644
--- a/pkgs/by-name/rh/rhash/package.nix
+++ b/pkgs/by-name/rh/rhash/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     "install"
     "install-lib-headers"
   ]
-  ++ lib.optionals (!enableStatic) [
+  ++ lib.optionals (!enableStatic && !stdenv.hostPlatform.isWindows) [
     "install-lib-so-link"
   ];
 
