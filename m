From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tarantool: use finalAttrs
Date: Wed, 10 Sep 2025 15:02:00 +0000
Message-ID: <441797.patch.a866a39ac9c9@nixpkgs.nixlore.dev>
In-Reply-To: <441797@nixpkgs.nixlore.dev>
References: <441797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441797/commits/a866a39ac9c99a7725867f5374e38554b73546cc
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarantool/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tarantool/package.nix b/pkgs/by-name/ta/tarantool/package.nix
index 33e5e3cd7386..4bc82dcd46e8 100644
--- a/pkgs/by-name/ta/tarantool/package.nix
+++ b/pkgs/by-name/ta/tarantool/package.nix
@@ -14,14 +14,14 @@
   nghttp2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tarantool";
   version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "tarantool";
     repo = "tarantool";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-NU+0R07Qrnew7+HeeJu6QnGfktEXFRxSZFwl48vjGZE=";
     fetchSubmodules = true;
   };
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DENABLE_DIST=ON"
-    "-DTARANTOOL_VERSION=${version}.builtByNix" # expects the commit hash as well
+    "-DTARANTOOL_VERSION=${finalAttrs.version}.builtByNix" # expects the commit hash as well
   ];
 
   meta = {
@@ -73,4 +73,4 @@ stdenv.mkDerivation rec {
     mainProgram = "tarantool";
     maintainers = with lib.maintainers; [ dit7ya ];
   };
-}
+})
