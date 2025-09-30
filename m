From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/61] swift: mark broken until the 5.10.1 update can be done
Date: Tue, 30 Sep 2025 01:45:42 +0000
Message-ID: <447364.patch.e61f6d162f21@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/e61f6d162f213b705866e7edb65de8cb90bc0c7b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/compiler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 25d7f37c4089..96d410972bf2 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -35,12 +35,11 @@
   cctools, # libtool
   sigtool,
   DarwinTools,
-  apple-sdk_13,
   darwinMinVersionHook,
 }:
 
 let
-  apple-sdk_swift = apple-sdk_13; # Use the SDK that was available when Swift shipped.
+  apple-sdk_swift = builtins.throw "Swift 5.8 requires the 13.3 SDK, which has been removed";
 
   deploymentVersion =
     if lib.versionOlder (targetPlatform.darwinMinVersion or "0") "10.15" then
@@ -824,5 +823,6 @@ stdenv.mkDerivation {
     # Swift doesn't support 32-bit Linux, unknown on other platforms.
     badPlatforms = lib.platforms.i686;
     timeout = 86400; # 24 hours.
+    broken = true; # Needs updated to 5.10.1 to build with the 14.4 SDK.
   };
 }
