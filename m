From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmod: add comments for all patches
Date: Thu, 11 Dec 2025 17:34:12 +0000
Message-ID: <469930.patch.c2112944d748@nixpkgs.nixlore.dev>
In-Reply-To: <469930@nixpkgs.nixlore.dev>
References: <469930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469930/commits/c2112944d74871a1f3fa66e5c469592bef5b71e0
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds comments to all patches to make the derivation more readable and
conform with the style guide
---
 pkgs/os-specific/linux/kmod/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
index f539ceca14e3..642b2b74d1ed 100644
--- a/pkgs/os-specific/linux/kmod/default.nix
+++ b/pkgs/os-specific/linux/kmod/default.nix
@@ -86,13 +86,26 @@ stdenv.mkDerivation rec {
   ++ lib.optional withStatic "--enable-static";
 
   patches = [
+    # Accept multiple default kernel module dirs at build-time, instead
+    # of hardcoding a single /lib/modules, and adjust module search logic
+    # accordingly (to account for multiple default directories)
     ./module-dir.patch
+
+    # Use portable implementation for basename API
+    #
+    # musl has removed the non-prototype declaration of basename from string.h
+    # which now results in build errors with clang-17+ compiler
+    #
+    # Implement GNU basename behavior using strchr which is portable across libcs
+    #
+    # Fixes "call to undeclared function 'basename'" error on clang+musl
     (fetchpatch {
       name = "musl.patch";
       url = "https://git.kernel.org/pub/scm/utils/kernel/kmod/kmod.git/patch/?id=11eb9bc67c319900ab00523997323a97d2d08ad2";
       hash = "sha256-CYG615elMWces6QGQRg2H/NL7W4XsG9Zvz5H+xsdFFo=";
     })
   ]
+  # Force configure.ac to accept --enable-static (no other changes necessary)
   ++ lib.optional withStatic ./enable-static.patch;
 
   postInstall = ''
