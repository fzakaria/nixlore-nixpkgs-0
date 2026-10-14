From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/82] swiftPackages: add `fixUnhelpfulCmakeRpathsHook`
Date: Wed, 14 Oct 2026 12:57:25 +0000
Message-ID: <574002.patch.ba9c981c87fb@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/ba9c981c87fbd8fd4ad702a84ac690e33e74be88
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Swift CMake does a few things that make packaging annoying (such as
stripping out rpaths added from the environment). This hook makes them
slightly less annoying.
---
 pkgs/top-level/swift-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index e5ec91af31fd..69a9b70957de 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -160,6 +160,27 @@ makeScopeWithSplicing' {
             ''
           );
 
+      fixUnhelpfulCmakeRpathsHook = makeSetupHook { name = "fix-unhelpful-cmake-rpaths-hook"; } (
+        # Swift disables environmental rpaths and tries to set `$ORIGIN`. The latter is probably fine, but the former
+        # messes with the tooling in Nixpkgs. This hook removes both of them just to be safe.
+        writeShellScript "fix-unhelpful-cmake-rpaths-hook" ''
+          function fixUnhelpfulCmakeRpaths() {
+            local f
+            while IFS= read -d "" f; do
+              if [[ "$(basename "$f")" = CMakeLists.txt || "''${f##*.}" = cmake ]]; then
+                echo "removing unhelpful rpath settings from '$f'"
+                # CMake allows non-zero numbers (including floating point numbers) to be truthy values, but assume that
+                # Swift isn’t doing something odd like using 3.141592653589793 as a truth value.
+                sed -E -i "$f" \
+                  -e 's/(^|\s|CMAKE_)INSTALL_RPATH "[^"]*"/\1INSTALL_RPATH ""/' \
+                  -e 's/(^|\s|CMAKE_)INSTALL_REMOVE_ENVIRONMENT_RPATH (1|ON|TRUE|Y|YES)/\1INSTALL_REMOVE_ENVIRONMENT_RPATH OFF/'
+              fi
+            done < <(grep -rlZ RPATH)
+          }
+          postPatchHooks+=(fixUnhelpfulCmakeRpaths)
+        ''
+      );
+
       /**
         Provides a list of patches for the specified major.minor version.
 
@@ -223,6 +244,7 @@ makeScopeWithSplicing' {
         swift_sources
         # Hooks to make it easier to deal with Swift packaging
         createToolchainStubsHook
+        fixUnhelpfulCmakeRpathsHook
         ;
 
       llvmPackages_upstream = llvmPackages;
