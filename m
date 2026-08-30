From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] swiftPackages_ng.swift-foundation-icu: init at 6.2.4
Date: Sun, 30 Aug 2026 03:42:41 +0000
Message-ID: <557896.patch.5e2ebf6050e9@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/5e2ebf6050e97e5c057c37d6f3802b544c47dd15
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream package vendors Apple’s ICU fork, but we already build it
as `darwin.ICU`. This package just provides the needed CMake files to
allow it to work with the rest of the Swift build process.
---
 .../files/SwiftFoundationICUConfig.cmake      |  5 ++
 .../sw/swift-foundation-icu/package.nix       | 54 +++++++++++++++++++
 .../compilers/swift_ng/sources-6.2.json       |  3 ++
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation-icu/files/SwiftFoundationICUConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation-icu/package.nix

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation-icu/files/SwiftFoundationICUConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation-icu/files/SwiftFoundationICUConfig.cmake
new file mode 100644
index 000000000000..83eef9ba0337
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation-icu/files/SwiftFoundationICUConfig.cmake
@@ -0,0 +1,5 @@
+add_library(_FoundationICU @buildType@ IMPORTED)
+set_target_properties(_FoundationICU PROPERTIES
+        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}icucore${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift"
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation-icu/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation-icu/package.nix
new file mode 100644
index 000000000000..5296a0e473f9
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation-icu/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  darwin,
+  swift_release,
+  swift_sources,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "swift-foundation-icu";
+  version = lib.getVersion darwin.ICU;
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift-foundation-icu";
+    tag = "swift-${swift_release}-RELEASE";
+    inherit (swift_sources.swift-foundation-icu) hash;
+  };
+
+  propagatedBuildInputs = [ (lib.getLib darwin.ICU) ];
+
+  buildCommand = ''
+    runPhase unpackPhase
+
+    # Provide a CMake module. This is primarily used to glue together parts of the Swift toolchain.
+    # Upstream provides a build that does this for us, but we want to reuse our existing ICU build.
+    mkdir -p "''${!outputDev}/lib/cmake/SwiftFoundationICU"
+    export dylibExt="${stdenvNoCC.hostPlatform.extensions.sharedLibrary}"
+
+    substitute ${./files/SwiftFoundationICUConfig.cmake} "''${!outputDev}/lib/cmake/SwiftFoundationICU/SwiftFoundationICUConfig.cmake" \
+      --replace-fail '@buildType@' ${if stdenvNoCC.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+      --replace-fail '@lib@' ${lib.escapeShellArg (lib.getLib darwin.ICU)} \
+      --replace-fail '@dev@' "''${!outputDev}"
+
+    # Copy headers to `_foundation_unicode`. The translation is needed to make sure they’re found in the tooclhain.
+    mkdir -p "$out/lib/swift/_foundation_unicode"
+    for header in ${lib.escapeShellArg (lib.getInclude darwin.ICU)}/include/unicode/*; do
+      # Not all files include other files, so these can’t be `--replace-fail`. Use both `"` and `<` to be thorough.
+      substitute "$header" "$out/lib/swift/_foundation_unicode/$(basename "$header")" \
+        --replace-quiet 'include "unicode/' 'include "_foundation_unicode/' \
+        --replace-quiet 'include <unicode/' 'include <_foundation_unicode/'
+    done
+    cp icuSources/include/_foundation_unicode/module.modulemap "$out/lib/swift/_foundation_unicode/module.modulemap"
+
+    recordPropagatedDependencies
+  '';
+
+  meta = {
+    description = "Shim package allowing the Darwin ICU packaging to be used with Swift Foundation.";
+    inherit (darwin.ICU.meta) license platforms;
+    teams = [ lib.teams.swift ];
+  };
+}
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index 416f3d9168e2..f5443d1abc95 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -11,6 +11,9 @@
   "swift-experimental-string-processing": {
     "hash": "sha256-WtLLqdvYTmLWSS5q42b8yXFrJcC+dUy4uTuCeIflRFs="
   },
+  "swift-foundation-icu": {
+    "hash": "sha256-C2rq5Q0F1id89mTN4+B/fKSvX1SEAf3/Zgvb/3IdsJ8="
+  },
   "swift-syntax": {
     "hash": "sha256-DMMVJQj590RGGBkTgA89u01ZP2B8kbJTmfu+oxzYPds="
   }
