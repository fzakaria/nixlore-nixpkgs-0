From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_55/82]_swiftPackages.swiftpmHook:_don=E2=80=99t_specify_?= =?utf-8?q?a_module_cache_path?=
Date: Wed, 14 Oct 2026 12:58:01 +0000
Message-ID: <574002.patch.571a2391039d@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/571a2391039d1470ea905d223b14eac2af7c491f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s no need to specify a module cache path manually when using the
Swift Build backend. Swift Build handles that for us, putting the module
cache at `.build/out/ModuleCache.noindex`.
---
 .../compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh         | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
index 82e58c11bd3a..6cd3c34dc160 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
@@ -40,7 +40,6 @@ swiftpmBuildPhase() {
     local flagsArray=(
         -j "$buildCores"
         -c "${swiftpmBuildConfig-release}"
-        -Xswiftc -module-cache-path -Xswiftc "$NIX_BUILD_TOP/module-cache"
     )
     concatTo flagsArray swiftpmFlags swiftpmFlagsArray
 
