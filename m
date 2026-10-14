From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/82] swiftPackages.swiftpmUnpackHook: disable the sandbox
Date: Wed, 14 Oct 2026 12:57:22 +0000
Message-ID: <574002.patch.8e783fc7b27a@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/8e783fc7b27a4db11f89ef3c7a97f4ccc6f76cef
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dumping the package requires building the manifest, which uses the
sandbox by default. We already patch SwiftPM to disable the sandbox when
building packages in Nixpkgs (because we are already using one), so this
is for consistency with `swiftpmBuildPhase` and `swiftpmCheckPhase`.
---
 .../compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh
index c991654efa92..f0190dfc2cef 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh
@@ -33,7 +33,7 @@ swiftpmUnpackDeps() {
            },
            "version": 7
          }
-       ' "$swiftpmDeps/workspace-state.json" <(swift package dump-package --package-path "$NIX_BUILD_TOP/$sourceRoot") \
+       ' "$swiftpmDeps/workspace-state.json" <(swift package --disable-sandbox dump-package --package-path "$NIX_BUILD_TOP/$sourceRoot") \
          > "$NIX_BUILD_TOP/$sourceRoot/.build/workspace-state.json~"
        mv "$NIX_BUILD_TOP/$sourceRoot/.build/workspace-state.json~" "$NIX_BUILD_TOP/$sourceRoot/.build/workspace-state.json"
 
