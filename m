From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/54] swiftPackages.swiftpmHook: fix copying module folders
Date: Tue, 13 Oct 2026 03:49:54 +0000
Message-ID: <573476.patch.98ccf2f68820@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/98ccf2f68820ad487dcd8d2e63e55787f45fec37
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modules can either be single, `.swiftmodule` files or folders with
platform-specific `.swiftinterface`, `.swiftmodule`, etc files in them.
---
 .../compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh       | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
index 2a76abd6a80e..cb593724c355 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
@@ -114,7 +114,8 @@ swiftpmInstallPhase() {
         install -D -t "${!outputLib}/lib" "${libsToInstall[@]}"
         # Only install modules if there are any library products.
         if [ -n "${modulesToInstall}" ]; then
-            install -D -t "${!outputInclude}/lib/swift/@swiftPlatform@" "${modulesToInstall[@]}"
+            mkdir -p "${!outputInclude}/lib/swift/@swiftPlatform@"
+            cp -Rv "${modulesToInstall[@]}" "${!outputInclude}/lib/swift/@swiftPlatform@"
         fi
     fi
 
