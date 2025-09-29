From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] swiftPackages.swift: update cxx-interop-test
Date: Mon, 29 Sep 2025 20:19:47 +0000
Message-ID: <447292.patch.e5aaa8c8e995@nixpkgs.nixlore.dev>
In-Reply-To: <447292@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292/commits/e5aaa8c8e995baa6bc7a0c8668674fe02dfa1ec7
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/cxx-interop-test/src/Package.swift        | 4 ++--
 .../compilers/swift/cxx-interop-test/src/Sources/main.swift   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/swift/cxx-interop-test/src/Package.swift b/pkgs/development/compilers/swift/cxx-interop-test/src/Package.swift
index e11bf47989ba..4c664f22c467 100644
--- a/pkgs/development/compilers/swift/cxx-interop-test/src/Package.swift
+++ b/pkgs/development/compilers/swift/cxx-interop-test/src/Package.swift
@@ -1,4 +1,4 @@
-// swift-tools-version: 5.8
+// swift-tools-version: 5.10
 
 import PackageDescription
 
@@ -9,7 +9,7 @@ let package = Package(
             name: "CxxInteropTest",
             path: "Sources",
             swiftSettings: [
-                .unsafeFlags(["-enable-experimental-cxx-interop"])
+                .interoperabilityMode(.Cxx)
             ]
         )
     ]
diff --git a/pkgs/development/compilers/swift/cxx-interop-test/src/Sources/main.swift b/pkgs/development/compilers/swift/cxx-interop-test/src/Sources/main.swift
index c4ea568704ff..abe1c879beba 100644
--- a/pkgs/development/compilers/swift/cxx-interop-test/src/Sources/main.swift
+++ b/pkgs/development/compilers/swift/cxx-interop-test/src/Sources/main.swift
@@ -1,3 +1,3 @@
 import CxxStdlib
 
-print(String(cxxString: std.string("Hello, world!")))
+print(String(std.string("Hello, world!")))
