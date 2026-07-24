From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lean4: enable __structuredAttrs and strictDeps
Date: Fri, 24 Jul 2026 17:43:48 +0000
Message-ID: <545312.patch.e9934e6fc312@nixpkgs.nixlore.dev>
In-Reply-To: <545312@nixpkgs.nixlore.dev>
References: <545312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545312/commits/e9934e6fc312c209c0e62e9036d6b261874e08bc
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean4/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index f56360a0646f..560b8e68b2f9 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
   version = "4.33.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "lean4";
@@ -100,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
+    cadical'
     cmake
     pkg-config
     makeWrapper
@@ -110,7 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gmp
     libuv
-    cadical'
     openssl
   ];
 
