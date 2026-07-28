From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openshadinglanguage: remove unneeded flags and inputs
Date: Tue, 28 Jul 2026 02:58:05 +0000
Message-ID: <546530.patch.d40ec2ae1b87@nixpkgs.nixlore.dev>
In-Reply-To: <546530@nixpkgs.nixlore.dev>
References: <546530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546530/commits/d40ec2ae1b873119d21ea13d982ee9a520a71327
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing these seems to cause no build issues or issues using in
Blender. `clang` in nativeBuildInputs should be redundant since
`LLVM_BC_GENERATOR` is set explicitly.
---
 pkgs/by-name/op/openshadinglanguage/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index d0f4997ccacd..2eb2dc65963c 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Build system implies llvm-config and llvm-as are in the same directory.
     # Override defaults.
     (lib.cmakeFeature "LLVM_BC_GENERATOR" "${clang}/bin/clang++")
-    (lib.cmakeFeature "LLVM_CONFIG" "${llvm.dev}/bin/llvm-config")
     (lib.cmakeFeature "LLVM_DIRECTORY" "${llvm}")
   ];
 
@@ -53,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     bison
-    clang
     cmake
     flex
   ];
