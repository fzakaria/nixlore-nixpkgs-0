From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages_13.compiler-rt: fix missing libcxx source
Date: Sun, 24 Aug 2025 03:46:38 +0000
Message-ID: <436350.patch.acd183d2efb2@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350/commits/acd183d2efb23f3877c448feec7d76bf6125b5dd
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/llvm/common/compiler-rt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 40ff633527ae..d60b14aefee6 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -62,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
         + lib.optionalString (lib.versionAtLeast release_version "14") ''
           cp -r ${monorepoSrc}/cmake "$out"
         ''
+        # Needs "libcxx/utils/merge_archives.py"
+        + lib.optionalString (lib.versions.major release_version == "13") ''
+          cp -r ${monorepoSrc}/libcxx "$out"
+        ''
         + lib.optionalString (lib.versionAtLeast release_version "21") ''
           cp -r ${monorepoSrc}/third-party "$out"
         ''
