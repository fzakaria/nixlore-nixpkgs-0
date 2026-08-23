From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-graphics-compiler: do not print every file in tree when creating the dummy git repo
Date: Sun, 23 Aug 2026 19:51:29 +0000
Message-ID: <555838.patch.98a0e9fee108@nixpkgs.nixlore.dev>
In-Reply-To: <555838@nixpkgs.nixlore.dev>
References: <555838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555838/commits/98a0e9fee108eb4f61c12fca04e2c9fb1d19d3c5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-graphics-compiler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index 2443b412dd65..3fa764c458db 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
     # The build system only applies patches when the sources are in a Git repository.
     git -C llvm-project init
     git -C llvm-project add .
-    git -C llvm-project -c user.name=nixbld -c user.email= commit -m stub
+    git -C llvm-project -c user.name=nixbld -c user.email= commit -m stub >/dev/null
 
     substituteInPlace llvm-project/llvm/projects/opencl-clang/cmake/modules/CMakeFunctions.cmake \
       --replace-fail 'COMMAND ''${GIT_EXECUTABLE} am --3way --keep-non-patch --ignore-whitespace -C0 ' \
