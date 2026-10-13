From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/54] swiftPackages.swiftpmHook: also pass library paths to SwiftPM
Date: Tue, 13 Oct 2026 03:49:55 +0000
Message-ID: <573476.patch.b44d7987a788@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/b44d7987a7884597bb0e37b74fb3f386397771d7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed when using the Swift Build backend, which may invoke
Clang via libclang, causing it not to be effectively unwrapped.
---
 .../compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
index cb593724c355..1b9256f5c7db 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
@@ -131,7 +131,7 @@ makeSwiftPMFindLibs() {
     local -A swiftpmLibFlags
     isystem_seen=
     iframework_seen=
-    for flag in ${NIX_CFLAGS_COMPILE-}; do
+    for flag in ${NIX_CFLAGS_COMPILE-} ${NIX_LDFLAGS-}; do
         if test -n "$isystem_seen" && test -d "$flag"; then
             isystem_seen=
             swiftpmLibFlags["${flag}"]="-Xcc -isystem -Xcc"
