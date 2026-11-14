From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbmc: fix build on darwin
Date: Sat, 14 Nov 2026 03:38:39 +0000
Message-ID: <587948.patch.0df9751da6d7@nixpkgs.nixlore.dev>
In-Reply-To: <587948@nixpkgs.nixlore.dev>
References: <587948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587948/commits/0df9751da6d776a13f6a8f7907984e983794b7d6
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libc++ 22 no longer supports macOS deployment targets below 11.0, and
cbmc hardcodes 10.15, which fails the build under -Werror.

Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
---
 pkgs/by-name/cb/cbmc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
index 720fb78f66ce..84239af90350 100644
--- a/pkgs/by-name/cb/cbmc/package.nix
+++ b/pkgs/by-name/cb/cbmc/package.nix
@@ -67,6 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/solvers/CMakeLists.txt \
      --replace-fail "@srccadical@" "$PWD/srccadical" \
      --replace-fail "@srcglucose@" "$PWD/srcglucose"
+
+    # libc++ 22 rejects the hardcoded macOS deployment target 10.15
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "set(CMAKE_OSX_DEPLOYMENT_TARGET 10.15)" ""
   ''
   + lib.optionalString (!stdenv.cc.isGNU) ''
     # goto-gcc rely on gcc
