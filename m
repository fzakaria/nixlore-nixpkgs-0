From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ripwire: fix build on `aarch64-darwin`
Date: Sat, 19 Sep 2026 16:58:14 +0000
Message-ID: <564985.patch.b153f87e9a58@nixpkgs.nixlore.dev>
In-Reply-To: <564985@nixpkgs.nixlore.dev>
References: <564985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564985/commits/b153f87e9a586e8ec6564d76b60bf3658b276b1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripwire/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ri/ripwire/package.nix b/pkgs/by-name/ri/ripwire/package.nix
index b8967b03869a..8bba0f62dc78 100644
--- a/pkgs/by-name/ri/ripwire/package.nix
+++ b/pkgs/by-name/ri/ripwire/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
     prependToVar cmakeFlags "-DCMAKE_C_COMPILER_AR=$(command -v $AR)"
     prependToVar cmakeFlags "-DCMAKE_C_COMPILER_RANLIB=$(command -v $RANLIB)"
+    prependToVar cmakeFlags "-DCMAKE_CXX_COMPILER_AR=$(command -v $AR)"
+    prependToVar cmakeFlags "-DCMAKE_CXX_COMPILER_RANLIB=$(command -v $RANLIB)"
   '';
 
   cmakeFlags = [
