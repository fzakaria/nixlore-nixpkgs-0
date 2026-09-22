From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] swiftPackages: add `patchesForVersion` helper
Date: Tue, 22 Sep 2026 02:26:11 +0000
Message-ID: <565702.patch.9f77516237a5@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/9f77516237a5fc56c33f32d07cde6662c7c4a94b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages used by the Swift toolchain require different patches
(both contents and which ones to apply). Rather than put a mess of
conditionals in each of the derivations, the patch logic is kept
separately for each version.
---
 pkgs/top-level/swift-packages.nix | 54 ++++++++++++++++++++++++++++++-
 1 file changed, 53 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index adb2edcf0bd6..d58b0c782be0 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -94,13 +94,65 @@ makeScopeWithSplicing' {
           ln -s ${lib.getExe' llvmPackages.llvm "llvm-libtool-darwin"} "$out/bin/libtool"
         '';
       };
+
+      /**
+        Provides a list of patches for the specified major.minor version.
+
+        # Inputs
+        `path`
+        : The path where to get patches (excluding version-based path components).
+          The function at `<path>/<version.major>.<version.minor>/default.nix` is called with `callPackage`.
+
+        `version`
+        : The package’s version for which to get patches (typically `finalAttrs.version`)
+
+        `...`
+        : Additional arguments passed to `callPackage`.
+
+        # Type
+        ```
+        patchesForVersion :: { path :: Path, version :: String, ... } -> [Derivation | Path]
+
+        # Examples
+        :::{.example}
+        ## `patchesForVersion` usage example
+
+        ```nix
+        patches = patchesForVersion {
+          version = "6.2.4";
+          path = ./patches;
+        }
+        => [
+        [
+          <path>/patches/6.2/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
+          <path>/patches/6.2/0002-Use-Nixpkgs-C-and-C-stdlib-paths-in-ClangImporter.patch
+          <path>/patches/6.2/0003-cmark-build-revamp.patch
+          <path>/patches/6.2/0004-sil-missing-headers.patch
+          «derivation /nix/store/nwpjbbdszqzk0idizcm5rza1w4iql0m1-0005-specify-liblto-path.patch.drv»
+          <path>/patches/6.2/0006-use-nixpkgs-libdispatch.patch
+          «derivation /nix/store/bxj26lblfhjz77aliyjgz6alpcxazs2l-0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch.drv»
+          «derivation /nix/store/x3nk6n2ar2j31xb40cijg7dalwrcm2sn-cfbe70db5d1e65bed2388f97ee52f65719c812b3.patch?full_index=1.drv»
+        ]
+        ```
+
+        :::
+      */
+      patchesForVersion =
+        { path, version, ... }@args:
+        let
+          args' = lib.removeAttrs args [
+            "path"
+            "version"
+          ];
+        in
+        self.callPackage (lib.path.append path (lib.versions.majorMinor version)) args';
     in
     {
       bootstrapStage = 2;
 
       buildSwiftPackages = bootstrapStage1SwiftPackages;
 
-      inherit llvm_libtool;
+      inherit llvm_libtool patchesForVersion;
 
       llvmPackages_upstream = llvmPackages;
 
