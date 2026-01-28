From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rocmPackages.llvm: use clang config file instead of deprecated GCC_INSTALL_PREFIX
Date: Wed, 28 Jan 2026 17:12:34 +0000
Message-ID: <484792.patch.5f83595ff1ea@nixpkgs.nixlore.dev>
In-Reply-To: <484792@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792/commits/5f83595ff1ea7e10ae0e7d01cc233d19f6dd5ae1
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/rocm-modules/llvm/default.nix | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix
index 77be091e4c62..d6a54f3b5387 100644
--- a/pkgs/development/rocm-modules/llvm/default.nix
+++ b/pkgs/development/rocm-modules/llvm/default.nix
@@ -197,10 +197,23 @@ let
         rm -rf $out/lib/cmake $out/lib/lib*.a
         mkdir -p $out/lib/clang/${llvmMajorVersion}/lib/linux/
         ln -s $out/lib/linux/libclang_rt.* $out/lib/clang/${llvmMajorVersion}/lib/linux/
+        mkdir -p $out/lib/clang/${llvmMajorVersion}/lib/${stdenv.hostPlatform.config}/
+        for f in $out/lib/linux/*-${stdenv.hostPlatform.parsed.cpu.name}.*; do
+          [ -e "$f" ] || continue
+          base="$(basename "$f" | sed 's/-${stdenv.hostPlatform.parsed.cpu.name}\././')"
+          ln -sf "$f" "$out/lib/clang/${llvmMajorVersion}/lib/${stdenv.hostPlatform.config}/$base"
+        done
 
         find $out -type f -exec sed -i "s|${cc.out}|$out|g" {} +
         find $out -type f -exec sed -i "s|${cc.dev}|$out|g" {} +
 
+        # Clang config file: redirect resource dir to the sysroot (where compiler-rt
+        # lives) and set GCC install prefix for header/library search
+        cat > $out/bin/${stdenv.hostPlatform.config}.cfg <<CFG
+        -resource-dir=$out/lib/clang/${llvmMajorVersion}
+        ${lib.optionalString (!withLibcxx) "--gcc-toolchain=${gcc-prefix}"}
+        CFG
+
         ${lib.getExe rdfind} -makesymlinks true ${
           builtins.concatStringsSep " " (map (x: "${x}/lib") paths)
         } $out/ # create links *within* the sysroot to save space
@@ -376,13 +389,7 @@ overrideLlvmPackagesRocm (s: {
         cmakeFlags =
           # TODO: Remove in followup, tblgen now works correctly but would rebuild
           (builtins.filter tablegenUsage old.cmakeFlags)
-          ++ commonCmakeFlags
-          ++ lib.optionals (!withLibcxx) [
-            # FIXME: Config file in rocm-toolchain instead of GCC_INSTALL_PREFIX?
-            # Expected to be fully removed eventually
-            "-DUSE_DEPRECATED_GCC_INSTALL_PREFIX=ON"
-            "-DGCC_INSTALL_PREFIX=${gcc-prefix}"
-          ];
+          ++ commonCmakeFlags;
         preFixup = ''
           ${toString old.preFixup or ""}
           moveToOutput "lib/lib*.a" "$dev"
