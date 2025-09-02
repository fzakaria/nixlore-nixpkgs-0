From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] swift.tests.cxx-interop-test: init
Date: Tue, 02 Sep 2025 03:27:57 +0000
Message-ID: <439408.patch.0ec026a14a57@nixpkgs.nixlore.dev>
In-Reply-To: <439408@nixpkgs.nixlore.dev>
References: <439408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439408/commits/0ec026a14a57f1adbc2a4a0d904a12887aef060a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this to verify the libc++ changes.
---
 .../compilers/swift/compiler/default.nix      |  4 ++
 .../swift/cxx-interop-test/default.nix        | 57 +++++++++++++++++++
 .../swift/cxx-interop-test/src/.gitignore     |  9 +++
 .../swift/cxx-interop-test/src/Package.swift  | 16 ++++++
 .../cxx-interop-test/src/Sources/main.swift   |  3 +
 .../compilers/swift/wrapper/default.nix       |  1 +
 6 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/cxx-interop-test/default.nix
 create mode 100644 pkgs/development/compilers/swift/cxx-interop-test/src/.gitignore
 create mode 100644 pkgs/development/compilers/swift/cxx-interop-test/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift/cxx-interop-test/src/Sources/main.swift

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index d8089b22e44f..561b89d6f8fb 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -756,6 +756,10 @@ stdenv.mkDerivation {
       swiftStaticLibSubdir
       ;
 
+    tests = {
+      cxx-interop-test = callPackage ../cxx-interop-test { };
+    };
+
     # Internal attr for the wrapper.
     _wrapperParams = wrapperParams;
   };
diff --git a/pkgs/development/compilers/swift/cxx-interop-test/default.nix b/pkgs/development/compilers/swift/cxx-interop-test/default.nix
new file mode 100644
index 000000000000..12640750d622
--- /dev/null
+++ b/pkgs/development/compilers/swift/cxx-interop-test/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  swift,
+  swiftpm,
+  swiftPackages,
+}:
+
+swiftPackages.stdenv.mkDerivation (finalAttrs: {
+  name = "swift-cxx-interop-test";
+
+  src = ./src;
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    binPath="$(swiftpmBinPath)"
+    mkdir -p -- "$out/bin"
+    cp -- "$binPath/${finalAttrs.meta.mainProgram}" "$out/bin"
+
+    runHook postInstall
+  '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out/bin/${finalAttrs.meta.mainProgram}" | grep 'Hello, world!'
+
+    runHook postInstallCheck
+  '';
+
+  doInstallCheck = true;
+
+  env = {
+    # Gross hack copied from `protoc-gen-swift` :(
+    LD_LIBRARY_PATH = lib.optionalString stdenv.hostPlatform.isLinux (
+      lib.makeLibraryPath [
+        swiftPackages.Dispatch
+      ]
+    );
+  };
+
+  meta = {
+    inherit (swift.meta)
+      team
+      platforms
+      badPlatforms
+      ;
+    license = lib.licenses.mit;
+    mainProgram = "CxxInteropTest";
+  };
+})
diff --git a/pkgs/development/compilers/swift/cxx-interop-test/src/.gitignore b/pkgs/development/compilers/swift/cxx-interop-test/src/.gitignore
new file mode 100644
index 000000000000..3b29812086f2
--- /dev/null
+++ b/pkgs/development/compilers/swift/cxx-interop-test/src/.gitignore
@@ -0,0 +1,9 @@
+.DS_Store
+/.build
+/Packages
+/*.xcodeproj
+xcuserdata/
+DerivedData/
+.swiftpm/config/registries.json
+.swiftpm/xcode/package.xcworkspace/contents.xcworkspacedata
+.netrc
diff --git a/pkgs/development/compilers/swift/cxx-interop-test/src/Package.swift b/pkgs/development/compilers/swift/cxx-interop-test/src/Package.swift
new file mode 100644
index 000000000000..e11bf47989ba
--- /dev/null
+++ b/pkgs/development/compilers/swift/cxx-interop-test/src/Package.swift
@@ -0,0 +1,16 @@
+// swift-tools-version: 5.8
+
+import PackageDescription
+
+let package = Package(
+    name: "CxxInteropTest",
+    targets: [
+        .executableTarget(
+            name: "CxxInteropTest",
+            path: "Sources",
+            swiftSettings: [
+                .unsafeFlags(["-enable-experimental-cxx-interop"])
+            ]
+        )
+    ]
+)
diff --git a/pkgs/development/compilers/swift/cxx-interop-test/src/Sources/main.swift b/pkgs/development/compilers/swift/cxx-interop-test/src/Sources/main.swift
new file mode 100644
index 000000000000..c4ea568704ff
--- /dev/null
+++ b/pkgs/development/compilers/swift/cxx-interop-test/src/Sources/main.swift
@@ -0,0 +1,3 @@
+import CxxStdlib
+
+print(String(cxxString: std.string("Hello, world!")))
diff --git a/pkgs/development/compilers/swift/wrapper/default.nix b/pkgs/development/compilers/swift/wrapper/default.nix
index d8b08cf5e3c2..b291426bc9e4 100644
--- a/pkgs/development/compilers/swift/wrapper/default.nix
+++ b/pkgs/development/compilers/swift/wrapper/default.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation (
         swiftArch
         swiftModuleSubdir
         swiftLibSubdir
+        tests
         ;
     };
   }
