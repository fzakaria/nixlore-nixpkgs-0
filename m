From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-graphics-compiler: avoid git gc data race
Date: Fri, 28 Aug 2026 08:10:01 +0000
Message-ID: <557296.patch.73453610d856@nixpkgs.nixlore.dev>
In-Reply-To: <557296@nixpkgs.nixlore.dev>
References: <557296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557296/commits/73453610d85663dae6e42e796316ea2fc5899cf1
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-graphics-compiler/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index 544fb1a1f2e5..f36a92c2197f 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -109,6 +109,7 @@ stdenv.mkDerivation rec {
     export HOME=$(mktemp -d)
     git config --global user.email ""
     git config --global user.name nixbld
+    git config --global gc.auto 0
     git -C llvm-project init
     git -C llvm-project add .
     git -C llvm-project commit -m stub >/dev/null
