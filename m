From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cpio: Fix build with gcc=15
Date: Mon, 18 Aug 2025 12:56:49 +0000
Message-ID: <434728.patch.e4e98bb0743e@nixpkgs.nixlore.dev>
In-Reply-To: <434728@nixpkgs.nixlore.dev>
References: <434728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434728/commits/e4e98bb0743eb03720f77068cc2949d83c3121ab
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpio/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cp/cpio/package.nix b/pkgs/by-name/cp/cpio/package.nix
index 879b52a98c7d..d2b2ed66fa1d 100644
--- a/pkgs/by-name/cp/cpio/package.nix
+++ b/pkgs/by-name/cp/cpio/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation rec {
 
   separateDebugInfo = true;
 
+  # The code won't compile in c23 mode.
+  # https://gcc.gnu.org/gcc-15/porting_to.html#c23-fn-decls-without-parameters
+  configureFlags = [
+    "CFLAGS=-std=gnu17"
+  ];
+
   preConfigure = lib.optionalString stdenv.hostPlatform.isCygwin ''
     sed -i gnu/fpending.h -e 's,include <stdio_ext.h>,,'
   '';
