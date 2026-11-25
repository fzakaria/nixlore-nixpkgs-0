From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] swift-corelibs-libdispatch: fix set but not used error with Clang 23
Date: Wed, 25 Nov 2026 17:58:21 +0000
Message-ID: <593194.patch.7bdb1cd5d982@nixpkgs.nixlore.dev>
In-Reply-To: <593194@nixpkgs.nixlore.dev>
References: <593194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593194/commits/7bdb1cd5d98277a90792d3b33e07929367307ec3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swift-corelibs-libdispatch/patches/6.2/default.nix  | 5 +++++
 .../sw/swift-corelibs-libdispatch/patches/6.4/default.nix  | 7 ++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.2/default.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.2/default.nix
index 34087594b748..6ed4fb78d476 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.2/default.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.2/default.nix
@@ -9,4 +9,9 @@
     url = "https://github.com/swiftlang/swift-corelibs-libdispatch/commit/38872e2d44d66d2fb94186988509defc734888a5.patch?full_index=1";
     hash = "sha256-BXTv79ej93CBrHtEzHDu+3WkIfzEctwyqBoPkNQQkAA=";
   })
+  # Fixes `error: variable '_dispatch_program_is_probably_callback_driven' set but not used` error with Clang 23.
+  (fetchpatch2 {
+    url = "https://github.com/swiftlang/swift-corelibs-libdispatch/commit/d545f73a398604cd4cd495ca5b1e74f24d0d72e5.patch?full_index=1";
+    hash = "sha256-9drePQi6nILy7ti4CIxqPWmfLEJ8j4OS7DLxl/9DOy8=";
+  })
 ]
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/default.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/default.nix
index 9b6c1f1a3bab..c9c7af71020c 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/default.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/default.nix
@@ -1,7 +1,12 @@
-{ }:
+{ fetchpatch2 }:
 
 [
   ./0001-gnu-install-dirs.patch
   # Nixpkgs includes `sys/cdefs.h` from Alpine, which breaks the build due to `-Werror`.
   ../6.2/0002-Don-t-include-sys-cdefs-on-Musl.patch
+  # Fixes `error: variable '_dispatch_program_is_probably_callback_driven' set but not used` error with Clang 23.
+  (fetchpatch2 {
+    url = "https://github.com/swiftlang/swift-corelibs-libdispatch/commit/d545f73a398604cd4cd495ca5b1e74f24d0d72e5.patch?full_index=1";
+    hash = "sha256-9drePQi6nILy7ti4CIxqPWmfLEJ8j4OS7DLxl/9DOy8=";
+  })
 ]
