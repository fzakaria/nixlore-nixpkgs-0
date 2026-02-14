From: "Diego Strebel" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbil: fix build
Date: Sat, 14 Feb 2026 23:59:10 +0000
Message-ID: <490533.patch.07db3a1fee0d@nixpkgs.nixlore.dev>
In-Reply-To: <490533@nixpkgs.nixlore.dev>
References: <490533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490533/commits/07db3a1fee0d763bb36475d7a5bd263ad1d4ea0e
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gerbil/build.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
index da91532cc12f..59831e36714c 100644
--- a/pkgs/development/compilers/gerbil/build.nix
+++ b/pkgs/development/compilers/gerbil/build.nix
@@ -74,6 +74,10 @@ stdenv.mkDerivation rec {
     "--enable-march=" # Avoid non-portable invalid instructions. Use =native if local build only.
   ];
 
+  env.NIX_CFLAGS_COMPILE =
+    # Required for legacy C code in source
+    "-Wno-error=implicit-function-declaration";
+
   configurePhase = ''
     export CC=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc \
            CXX=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++ \
