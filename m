From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.sysrootCompiler: use __structuredAttrs instead of passAsFile
Date: Wed, 26 Aug 2026 00:41:16 +0000
Message-ID: <556584.patch.7c6e4152f682@nixpkgs.nixlore.dev>
In-Reply-To: <556584@nixpkgs.nixlore.dev>
References: <556584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556584/commits/7c6e4152f6824a7225604356a7b1d959a61123d9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/llvm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix
index 99f358656679..1ff69dea9692 100644
--- a/pkgs/development/rocm-modules/llvm/default.nix
+++ b/pkgs/development/rocm-modules/llvm/default.nix
@@ -180,10 +180,10 @@ let
         pname = name;
         # If this is erroring, try why-depends --precise on the symlinkJoin of inputs to look for the problem
         # nix why-depends --precise .#rocmPackages.llvm.rocm-toolchain.linked /store/path/its/not/allowed
-        disallowedRequisites = disallowedRefsForToolchain;
+        outputChecks.out.disallowedRequisites = disallowedRefsForToolchain;
         passthru.linked = linked;
-        linkPaths = linkPaths;
-        passAsFile = [ "linkPaths" ];
+        inherit linkPaths;
+        __structuredAttrs = true;
         # TODO(@LunNova): Try to use --sysroot with clang in its original location instead of
         # relying on copying the binary?
         # $clang/bin/clang++ --sysroot=$rocm-toolchain is not equivalent
@@ -221,7 +221,7 @@ let
           builtins.concatStringsSep " " (map (x: "${x}/lib") paths)
         } $out/ # create links *within* the sysroot to save space
 
-        for i in $(cat $linkPathsPath); do
+        for i in "''${linkPaths[@]}"; do
           ${lib.getExe lndir} -silent $i $out
         done
 
