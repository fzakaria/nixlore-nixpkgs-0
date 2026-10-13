From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/54] swiftPackages.swift-build: patch sigtool to sign test bundles
Date: Tue, 13 Oct 2026 03:50:35 +0000
Message-ID: <573476.patch.c0295ad50648@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/c0295ad5064863b41bf7fca8dcf771818631bde3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift/by-name/sw/swift-build/package.nix  | 15 ++++-
 .../sw/swift-build/sigtool-xctest.patch       | 57 +++++++++++++++++++
 2 files changed, 71 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-build/sigtool-xctest.patch

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index bbfdbf2edf6b..a06523cb8346 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -9,6 +9,7 @@
   gnumake,
   gnused,
   iconv,
+  libplist,
   libtapi,
   llvmPackages,
   ninja,
@@ -36,6 +37,17 @@ let
   swift' = swift.override {
     enableRepl = false;
   };
+
+  # FIXME: Drop once `darwin.sigtool` has a new release.
+  sigtool = darwin.sigtool.overrideAttrs (old: {
+    version = "0.2.2-unstable-2026-10-14";
+    src = fetchFromGitHub {
+      owner = "nix-community";
+      repo = "sigtool";
+      rev = "de5de43c5f8bd97bce4de4a8cfc1b3708074a2b2";
+      hash = lib.fakeHash;
+    };
+  });
 in
 
 # Swift Build is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
@@ -59,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Remove as many impure paths as possible.
     (replaceVars ./patches/0001-replace-impure-paths.patch {
-      inherit (darwin) graphics_cmds sigtool;
+      inherit (darwin) graphics_cmds;
       inherit (llvmPackages) llvm;
       inherit (xcbuild) xcrun;
       inherit bashNonInteractive;
@@ -69,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit gnused;
       inherit iconv;
       inherit re-derq;
+      inherit sigtool;
       inherit what;
       tapi = lib.getBin libtapi;
     })
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/sigtool-xctest.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/sigtool-xctest.patch
new file mode 100644
index 000000000000..3deadfdc6a95
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/sigtool-xctest.patch
@@ -0,0 +1,57 @@
+diff --git a/README.md b/README.md
+index cae214380b..99e1ba502c 100644
+--- a/README.md
++++ b/README.md
+@@ -73,7 +73,7 @@ ### Hardened runtime
+ 
+ ### Bundle signing
+ 
+-`codesign` accepts a path to a `.framework`, `.app`, `.bundle`, or `.xpc`
++`codesign` accepts a path to a `.framework`, `.app`, `.bundle`, `.xpc`, or `.xctest`
+ directory (or a `Foo.framework/Versions/X` subpath). For bundles it:
+ 
+   - reads `CFBundleIdentifier` from `Info.plist` (XML or binary plist) as the
+diff --git a/bundle.cpp b/bundle.cpp
+index 788b569f5b..cfb679a430 100644
+--- a/bundle.cpp
++++ b/bundle.cpp
+@@ -154,7 +154,7 @@ Bundle detectBundle(const std::string& rawPath) {
+     }
+ 
+     // App / generic .app-style bundle: Foo.app
+-    if (endsWith(path, ".app") || endsWith(path, ".bundle") || endsWith(path, ".xpc")) {
++    if (endsWith(path, ".app") || endsWith(path, ".bundle") || endsWith(path, ".xpc") || endsWith(path, ".xctest")) {
+         b.type = Bundle::Type::App;
+         b.root = path;
+         b.contentsRoot = path + "/Contents";
+@@ -169,7 +169,7 @@ Bundle detectBundle(const std::string& rawPath) {
+         std::string execName = values[1];
+         if (execName.empty()) {
+             std::string base = basename(path);
+-            for (const auto& suffix : {".app", ".bundle", ".xpc"}) {
++            for (const auto& suffix : {".app", ".bundle", ".xpc", ".xctest"}) {
+                 if (endsWith(base, suffix)) {
+                     execName = base.substr(0, base.size() - std::string{suffix}.size());
+                     break;
+@@ -186,7 +186,7 @@ Bundle detectBundle(const std::string& rawPath) {
+ 
+     throw std::runtime_error{
+             "directory '" + rawPath + "' is not a recognised bundle "
+-            "(*.framework, *.app, *.bundle, *.xpc)"};
++            "(*.framework, *.app, *.bundle, *.xpc, *.xctest)"};
+ }
+ 
+ };
+diff --git a/resources.cpp b/resources.cpp
+index 5067df1d09..b21b7723e3 100644
+--- a/resources.cpp
++++ b/resources.cpp
+@@ -91,7 +91,7 @@ void walk(const std::string& walkRoot, const std::string& subdir,
+ }
+ 
+ bool looksLikeBundleSuffix(const std::string& name) {
+-    static const char* suffixes[] = {".framework", ".app", ".xpc", ".bundle"};
++    static const char* suffixes[] = {".framework", ".app", ".xpc", ".bundle", ".xctest"};
+     for (auto* s : suffixes) {
+         size_t sl = std::string{s}.size();
+         if (name.size() > sl
