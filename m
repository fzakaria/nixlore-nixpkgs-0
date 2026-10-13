From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/54] swiftPackages.swiftpmHook: enable Swift Testing on Darwin
Date: Tue, 13 Oct 2026 03:49:56 +0000
Message-ID: <573476.patch.048e8131cfa3@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/048e8131cfa3c4cbec06941186303821d6d0f4dd
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swiftpmHook/package.nix        | 3 +++
 .../compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh      | 4 ++++
 2 files changed, 7 insertions(+)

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
index 1b9256f5c7db..18813c897089 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
@@ -61,6 +61,10 @@ swiftpmCheckPhase() {
     )
     concatTo flagsArray swiftpmFlags swiftpmFlagsArray
 
+    if [ "@disableXCTest@" = 1 ]; then
+        appendToVar flagsArray --disable-xctest
+    fi
+
     echoCmd 'check flags' "${flagsArray[@]}"
     TERM=dumb swift test "${flagsArray[@]}"
 
