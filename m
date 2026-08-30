From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] doc: update Swift documentation for the new packaging
Date: Sun, 30 Aug 2026 03:43:59 +0000
Message-ID: <557896.patch.be9fc8210149@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/be9fc8210149b5300e1d6fbe962176a8f15e0f51
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/swift.section.md | 196 ++++++++++++++--------
 doc/redirects.json                        |  19 ++-
 2 files changed, 146 insertions(+), 69 deletions(-)

diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index 76e4962fe9e3..eb826246613f 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -11,47 +11,86 @@ nix-shell -p swift --run 'swiftc -' <<< 'print("Hello world!")'
 
 The `swift` package also provides the `swift` command, with some caveats:
 
-- Swift Package Manager (SwiftPM) is packaged separately as `swiftpm`. If you
-  need functionality like `swift build`, `swift run`, `swift test`, you must
-  also add the `swiftpm` package to your closure.
-- On Darwin, the `swift repl` command requires an Xcode installation. This is
-  because it uses the system LLDB debugserver, which has special entitlements.
+- Swift Package Manager (SwiftPM) is packaged separately as `swiftpm`.
+  If you need functionality like `swift build`, `swift run`, `swift test`, you must also add the `swiftpm` package to your closure.
+- On Darwin, the `swift repl` command requires an Xcode installation.
+  This is because it uses the system LLDB debugserver, which has special entitlements.
 
 ## Module search paths {#ssec-swift-module-search-paths}
 
-Like other toolchains in Nixpkgs, the Swift compiler executables are wrapped
-to help Swift find your application's dependencies in the Nix store. These
-wrappers scan the `buildInputs` of your package derivation for specific
-directories where Swift modules are placed by convention, and automatically
-add those directories to the Swift compiler search paths.
+The Swift compiler executables are patched to find the C and C++ standard libraries associated with its target platform, but they are not wrapped.
+They will not find your application’s dependencies automatically in the Nix store.
+Your build system is expected to handle this for you.
 
-Swift follows different conventions depending on the platform. The wrappers
-look for the following directories:
+SwiftPM provides a hook that scans the `buildInputs` of your package derivation for specific directories where the Swift modules are placed by convention.
+These directories are added automatically to `swiftpmFlags` when the hook runs.
+Swift in Nixpkgs follows a few conventions when installing dependencies:
 
-- On Darwin platforms: `lib/swift/macosx`
-  (If not targeting macOS, replace `macosx` with the Xcode platform name.)
-- On other platforms: `lib/swift/linux/x86_64`
-  (Where `linux` and `x86_64` are from lowercase `uname -sm`.)
-- For convenience, Nixpkgs also adds `lib/swift` to the search path.
-  This can save a bit of work packaging Swift modules, because many Nix builds
-  will produce output for just one target anyway.
+- Libraries (both shared and static) are installed to `lib`.
+  This differs from upstream packaging, but it matches how other langauges are packaged in Nixpkgs.
+  This allows Swift packages to take advantage of existing tooling that expects libraries to be installed in this standard location.
+- Modules are installed to `lib/swift/<platform>` where `<platform>` is the Swift platform for your host platform (e.g., `lib/swift/macosx` or `lib/swift/linux`).
+  Note that Linux modules may be installed in a directory specific to the target architecture(e.g., `lib/swift/linux/x86_64`), but this is uncommon.
+  Upstream Swift appears to be moving away from this convention.
 
 ## Core libraries {#ssec-swift-core-libraries}
 
-In addition to the standard library, the Swift toolchain contains some
-additional 'core libraries' that, on Apple platforms, are normally distributed
-as part of the OS or Xcode. These are packaged separately in Nixpkgs and can
-be found (for use in `buildInputs`) as:
+The `swift` package contains a complete toolchain with the Swift stdlib, Dispatch, Foundation, XCTest, and Swift Testing.
+These packages do not need to  be added to `buildInputs` when packaging applications.
+The Swift compiler will  find them automatically in the `swift` toolchain.
 
-- `swiftPackages.Dispatch`
-- `swiftPackages.Foundation`
-- `swiftPackages.XCTest`
+If you do need to use these packages outside of the Swift toolchain, they are  available in the following packages:
+
+- `swiftPackages.stdlib` contains the Swift stdlib and backdeployment dylibs.
+- `swiftPackages.swift-corelibs-libdispatch` contains the Dispatch framework.
+- `swiftPackages.swift-corelibs-foundation` contains the Foundation framework.
+- `swiftPackages.swift-corelibs-xctest` and `swiftPackages.swift-testing` contain the XCTest and Swift Testing frameworks respectively.
+
+Note: On Darwin, the Swift stdlib has been removed from the SDK.
+The Swift toolchain contains the stubs and modules required to build Swift applications with the following exceptions:
+
+- Swift Differentiation is shipped as a dylib in Nixpkgs because it is no longer shipped with the OS (as of macOS 26.4).
+  This allows packages using Swift Differentiation to work regardless of OS version.
+- The Span back-deployment dylib is shipped with the stdlib.
+- This is expected because back-deployment dylibs are normally shipped with the toolchain.
+- FoundationMacros is built and shipped as a dylib in `swiftPackages.swift-foundation` and included in the toolchain.
+  Macros are actually compiler plugins executed at build time.
+  Without this, FoundationMacros would not work on Darwin.
 
 ## Packaging with SwiftPM {#ssec-swift-packaging-with-swiftpm}
 
-Nixpkgs includes a small helper `swiftpm2nix` that can fetch your SwiftPM
-dependencies for you, when you need to write a Nix expression to package your
-application.
+Nixpkgs includes two ways to package dependencies for Swift applications: `fetchSwiftPMDeps` and `swiftpm2nix`.
+While `swiftpm2nix` is not deprecated, using `fetchSwiftPMDeps` is preferred because it is easier to use and does not (usually) require shipping extra files with your package.
+
+### Packaging with `fetchSwiftPMDeps` {#ssec-swift-packaging-with-fetch-swiftpm-deps}
+
+Swift provides a fetcher that will download all of your dependencies based on the `Package.resolved` shipped by your package.
+If your package does not ship one, you will have to generate it yourself and provide it with your package.
+Otherwise, set `swiftpmDeps` as follows:
+
+```nix
+{
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit src;
+    hash = "sha256-1KfyrQXE1HaO9WsuskzgiiEZxM/oelp40Jwzr8xJEL4=";
+  };
+}
+```
+
+The `src` attribute is required as is the `hash`.
+The first time you build your  package, you will need to set `hash` to an empty value by using `lib.fakeHash` to get the hash for your dependencies.
+The following optional attributes can also be used:
+
+- `name`: Sets the name of the vendored dependencies fixed-output derivation.
+  You can also use `pname` and `version` to set the `name`.
+  This is often easier because you can inherit them from `finalAttrs`.
+- `sourceRoot`: Sets the path where `Package.swift` and `Package.resolved` can be found if they are not in their default, top-level location.
+- `patches`: Can be used to apply patches to your project before the dependencies are vendored.
+  This is useful to update `Package.swift` or `Package.resolved`.
+- `postPatch`: Can be used to perform extra steps after patching.
+  You can copy a custom `Package.resolved` in `postPatch`.
+
+### Packaging with `swiftpm2nix` {#ssec-swift-packaging-with-swiftpm2nix}
 
 The first step is to run the generator:
 
@@ -65,8 +104,8 @@ swift package resolve
 swiftpm2nix
 ```
 
-This produces some files in a directory `nix`, which will be part of your Nix
-expression. The next step is to write that expression:
+This produces some files in a directory `nix`, which will be part of your Nix  expression.
+The next step is to write that expression:
 
 ```nix
 {
@@ -126,6 +165,31 @@ stdenv.mkDerivation (finalAttrs: {
 })
 ```
 
+#### Patching dependencies {#ssec-swiftpm-patching-dependencies}
+
+In some cases, it may be necessary to patch a SwiftPM dependency.
+SwiftPM dependencies are located in `.build/checkouts`, but the `swiftpm2nix` helper provides these as symlinks to read-only `/nix/store` paths.
+To patch them, we need to make them writable.
+
+A special function `swiftpmMakeMutable` is available to replace the symlink with a writable copy:
+
+```nix
+{
+  configurePhase = ''
+    runHook preConfigure
+
+    ${generated.configure}
+
+    # Replace the dependency symlink with a writable copy.
+    swiftpmMakeMutable swift-crypto
+    # Now apply a patch.
+    patch -p1 -d .build/checkouts/swift-crypto -i ${./some-fix.patch}
+
+    runHook postConfigure
+  '';
+}
+```
+
 ### Custom build flags {#ssec-swiftpm-custom-build-flags}
 
 If you'd like to build a different configuration than `release`:
@@ -142,13 +206,11 @@ It is also possible to provide additional flags to `swift build`:
 
 The default `buildPhase` already passes `-j` for parallel building.
 
-If these two customization options are insufficient, provide your own
-`buildPhase` that invokes `swift build`.
+If these two customization options are insufficient, provide your own `buildPhase` that invokes `swift build`.
 
 ### Running tests {#ssec-swiftpm-running-tests}
 
-Including `swiftpm` in your `nativeBuildInputs` also provides a default
-`checkPhase`, but it must be enabled with:
+Including `swiftpm` in your `nativeBuildInputs` also provides a default `checkPhase`, but it must be enabled with:
 
 ```nix
 { doCheck = true; }
@@ -156,48 +218,48 @@ Including `swiftpm` in your `nativeBuildInputs` also provides a default
 
 This essentially runs: `swift test -c release`
 
-### Patching dependencies {#ssec-swiftpm-patching-dependencies}
-
-In some cases, it may be necessary to patch a SwiftPM dependency. SwiftPM
-dependencies are located in `.build/checkouts`, but the `swiftpm2nix` helper
-provides these as symlinks to read-only `/nix/store` paths. To patch
-them, we need to make them writable.
+### Installing packages {#ssec-swiftpm-install-phase}
 
-A special function `swiftpmMakeMutable` is available to replace the symlink
-with a writable copy:
+SwiftPM provides a default install phase that installs any products specified in your package’s `Package.swift`.
+If your package does not specify any products, which is not uncommon, you will have to manually install them to `out`.
+To disable the SwiftPM install phase, include the following in your derivation:
 
 ```nix
-{
-  configurePhase = ''
-    runHook preConfigure
+{ dontUseSwiftpmInstall = true; }
+```
 
-    ${generated.configure}
+## Hooks {#ssec-swift-hooks}
 
-    # Replace the dependency symlink with a writable copy.
-    swiftpmMakeMutable swift-crypto
-    # Now apply a patch.
-    patch -p1 -d .build/checkouts/swift-crypto -i ${./some-fix.patch}
+Swift provides the following hooks to automate builds and unpack dependencies:
 
-    runHook postConfigure
-  '';
-}
-```
+- `swiftpmHook`: Propagated by `swiftpm`.
+  Also propagates `swiftpmUnpackHook`.
+  Provides build, install, and check phases. It also adds any dependencies found in `buildInputs` to `swiftpmFlags`.
+- `swiftpmUnpackHook`: Sets up `workspace-state.json` and links vendored dependencies to the top-level `Packages` directory in the build environment.
+
+Swift also provides a hook with the toolchain to replace rpath references to  the toolchain with references to the stdlib package.
+This hook is used automatically by the `swift` package.
+This avoids pulling the entire toolchain into the closure of your package.
 
 ## Considerations for custom build tools {#ssec-swift-considerations-for-custom-build-tools}
 
 ### Linking the standard library {#ssec-swift-linking-the-standard-library}
 
-The `swift` package has a separate `lib` output containing just the Swift
-standard library, to prevent Swift applications needing a dependency on the
-full Swift compiler at runtime. Linking with the Nixpkgs Swift toolchain
-already ensures binaries correctly reference the `lib` output.
+The Swift stdlib is packaged separately as `swiftPackages.stdlib`.
+The shared and static libraries are installed to `lib`.
+Most tooling in Nixpkgs should find them automatically when linking.
+The stdlib provides a hook to change any rpaths pointing to the toolchain to point to the stdlib instead.
+
+The stdlib modules are installed to `lib/swift/<platform>` in the `dev` output of the stdlib package.
+These are symlinked together into the `swift` toolchain.
+If your build tools locate the modules relative to the `swift` compiler  executable, it should do the right thing automatically.
+
+### Accessing properties of the Swift platform {#ssec-swift-platform-properties}
 
-Sometimes, Swift is used only to compile part of a mixed codebase, and the
-link step is manual. Custom build tools often locate the standard library
-relative to the `swift` compiler executable, and while the result will work,
-when this path ends up in the binary, it will have the Swift compiler as an
-unintended dependency.
+The architecture, platform, and triple used by Swift is available as attributes on the build/host/targetPlatform for the `stdenv`.
 
-In this case, you should investigate how your build process discovers the
-standard library, and override the path. The correct path will be something
-like: `"${swift.swift.lib}/${swift.swiftModuleSubdir}"`
+- `stdenv.<platform>.swift.platform`: The Swift platform (e.g., `macosx` for macOS, `linux` for Linux, etc).
+- `stdenv.<platform>.swift.arch`: The Swift architecture (e.g., `arm64` for Darwin or `aarch64` for Linux, `x86_64`, etc).
+- `stdenv.<platform>.swift.triple`: The triple used by Swift.
+  This is the same as `stdenv.<platform>.config` except on Darwin.
+  On Darwin, it uses the OS name instead of `darwin` and includes the deployment target (e.g., `arm64-apple-macosx14.0`).
diff --git a/doc/redirects.json b/doc/redirects.json
index 0bafda225709..ffcc105de889 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -4593,14 +4593,26 @@
   "ssec-swift-packaging-with-swiftpm": [
     "index.html#ssec-swift-packaging-with-swiftpm"
   ],
+  "ssec-swift-packaging-with-fetch-swiftpm-deps": [
+    "index.html#ssec-swift-packaging-with-fetch-swiftpm-deps"
+  ],
+  "ssec-swift-packaging-with-swiftpm2nix": [
+    "index.html#ssec-swift-packaging-with-swiftpm2nix"
+  ],
+  "ssec-swiftpm-patching-dependencies": [
+    "index.html#ssec-swiftpm-patching-dependencies"
+  ],
   "ssec-swiftpm-custom-build-flags": [
     "index.html#ssec-swiftpm-custom-build-flags"
   ],
   "ssec-swiftpm-running-tests": [
     "index.html#ssec-swiftpm-running-tests"
   ],
-  "ssec-swiftpm-patching-dependencies": [
-    "index.html#ssec-swiftpm-patching-dependencies"
+  "ssec-swiftpm-install-phase": [
+    "index.html#ssec-swiftpm-install-phase"
+  ],
+  "ssec-swift-hooks": [
+    "index.html#ssec-swift-hooks"
   ],
   "ssec-swift-considerations-for-custom-build-tools": [
     "index.html#ssec-swift-considerations-for-custom-build-tools"
@@ -4608,6 +4620,9 @@
   "ssec-swift-linking-the-standard-library": [
     "index.html#ssec-swift-linking-the-standard-library"
   ],
+  "ssec-swift-platform-properties": [
+    "index.html#ssec-swift-platform-properties"
+  ],
   "sec-language-tcl": [
     "index.html#sec-language-tcl"
   ],
