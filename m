From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] swiftPackages.swift-docc: add patch for modern LLVM
Date: Tue, 02 Sep 2025 03:28:04 +0000
Message-ID: <439408.patch.1884f3de79c0@nixpkgs.nixlore.dev>
In-Reply-To: <439408@nixpkgs.nixlore.dev>
References: <439408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439408/commits/1884f3de79c051f5c9e4da171fac7097ac6e7b6b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/swift-docc/default.nix          | 11 ++++++++++-
 .../compilers/swift/swift-docc/fix-swift-nio.patch  | 13 +++++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/swift/swift-docc/fix-swift-nio.patch

diff --git a/pkgs/development/compilers/swift/swift-docc/default.nix b/pkgs/development/compilers/swift/swift-docc/default.nix
index 5dbcf50e83bf..2ec0b4c10746 100644
--- a/pkgs/development/compilers/swift/swift-docc/default.nix
+++ b/pkgs/development/compilers/swift/swift-docc/default.nix
@@ -30,7 +30,16 @@ stdenv.mkDerivation {
     XCTest
   ];
 
-  configurePhase = generated.configure;
+  configurePhase =
+    generated.configure
+    # Fix the build with modern Clang.
+    #
+    # Based on the upstream fix for Musl:
+    # <https://github.com/apple/swift-nio/commit/fc6e3c0eefb28adf641531180b81aaf41b02ed20>
+    + ''
+      swiftpmMakeMutable swift-nio
+      patch -p1 -d .build/checkouts/swift-nio -i ${./fix-swift-nio.patch}
+    '';
 
   # We only install the docc binary, so don't need the other products.
   # This works around a failure building generate-symbol-graph:
diff --git a/pkgs/development/compilers/swift/swift-docc/fix-swift-nio.patch b/pkgs/development/compilers/swift/swift-docc/fix-swift-nio.patch
new file mode 100644
index 000000000000..ccab988906fa
--- /dev/null
+++ b/pkgs/development/compilers/swift/swift-docc/fix-swift-nio.patch
@@ -0,0 +1,13 @@
+diff --git a/Package.swift b/Package.swift
+index 39c6fb4b2f..02c08b898d 100644
+--- a/Package.swift
++++ b/Package.swift
+@@ -26,7 +26,7 @@
+     .target(name: "NIOFoundationCompat", dependencies: ["NIO"]),
+     .target(name: "CNIOAtomics", dependencies: []),
+     .target(name: "CNIOSHA1", dependencies: []),
+-    .target(name: "CNIOLinux", dependencies: []),
++    .target(name: "CNIOLinux", dependencies: [], cSettings: [.define("_GNU_SOURCE")]),
+     .target(name: "CNIODarwin", dependencies: [], cSettings: [.define("__APPLE_USE_RFC_3542")]),
+     .target(name: "CNIOWindows", dependencies: []),
+     .target(name: "NIOConcurrencyHelpers",
