From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/82] swiftPackages.swiftpmHook: enable Swift Testing on Darwin
Date: Wed, 14 Oct 2026 12:57:17 +0000
Message-ID: <574002.patch.2583afa7f73d@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/2583afa7f73d1a14b583ae5cf488da3941e69921
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swiftpmHook/package.nix      | 3 +++
 .../compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh    | 6 +++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/package.nix
index 8b3a253e4308..0ac041ac84c1 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/package.nix
@@ -39,5 +39,8 @@ makeSetupHook {
     swiftPlatform = stdenv.hostPlatform.swift.platform;
     install_name_tool = lib.getExe' llvmPackages_upstream.llvm "llvm-install-name-tool";
     jq = lib.getExe jq;
+    # XCTest on Darwin requires the XCTest framework from Xcode, which we can’t distribute.
+    # Fortunately, pure Swift Testing can work without using XCTest.
+    disableXCTest = stdenv.hostPlatform.isDarwin;
   };
 } ./setup-hook.sh
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
index 1b9256f5c7db..a3d1b5b89e8c 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
@@ -61,8 +61,12 @@ swiftpmCheckPhase() {
     )
     concatTo flagsArray swiftpmFlags swiftpmFlagsArray
 
+    if [ "@disableXCTest@" = 1 ]; then
+        appendToVar flagsArray --disable-xctest
+    fi
+
     echoCmd 'check flags' "${flagsArray[@]}"
-    TERM=dumb swift test "${flagsArray[@]}"
+    TERM=dumb swift test --disable-sandbox "${flagsArray[@]}"
 
     runHook postCheck
 }
