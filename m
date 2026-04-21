From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] darwin-sdk-setup, bintools-wrapper: iOS platform handling
Date: Tue, 21 Apr 2026 14:27:29 +0000
Message-ID: <512100.patch.a3e7e9651a3a@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/a3e7e9651a3adac5062c226cbbbcafd76a93b2dc
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Substitute @xcodePlatform@ so SDKROOT resolves the right platform SDK
instead of hardcoded MacOSX; export the deployment-target variable.
---
 .../build-support/bintools-wrapper/default.nix |  3 +++
 .../wrapper-common/darwin-sdk-setup.bash       | 18 ++++++++++++++----
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 69dc6afc9f93..5b5ff45739d6 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -473,6 +473,9 @@ stdenvNoCC.mkDerivation {
     darwinSdkVersion = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinSdkVersion;
     darwinMinVersion = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersion;
     darwinMinVersionVariable = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersionVariable;
+    xcodePlatform = lib.optionalString targetPlatform.isDarwin (
+      targetPlatform.xcodePlatform or "MacOSX"
+    );
     # Wrapped compilers should do something useful even when no SDK is provided at `DEVELOPER_DIR`.
     ${if stdenvNoCC.targetPlatform.isDarwin && apple-sdk != null then "fallback_sdk" else null} =
       apple-sdk.__spliced.buildTarget or apple-sdk;
diff --git a/pkgs/build-support/wrapper-common/darwin-sdk-setup.bash b/pkgs/build-support/wrapper-common/darwin-sdk-setup.bash
index 3b31a4aa6981..786267d7322d 100644
--- a/pkgs/build-support/wrapper-common/darwin-sdk-setup.bash
+++ b/pkgs/build-support/wrapper-common/darwin-sdk-setup.bash
@@ -4,13 +4,23 @@ accumulateRoles
 # which is a signal that we're targetting darwin.
 if [[ "@darwinMinVersion@" ]]; then
     # `DEVELOPER_DIR` is used to dynamically locate libSystem (and the SDK frameworks) based on the SDK at that path.
-    mangleVarSingle DEVELOPER_DIR ${role_suffixes[@]+"${role_suffixes[@]}"}
-
     # Allow wrapped compilers to do something useful when no `DEVELOPER_DIR` is set, which can happen when
     # the compiler is run outside of a stdenv or intentionally in an environment with no environment variables set.
-    export DEVELOPER_DIR=${DEVELOPER_DIR_@suffixSalt@:-@fallback_sdk@}
+    export DEVELOPER_DIR=${DEVELOPER_DIR_@suffixSalt@:-${DEVELOPER_DIR:-@fallback_sdk@}}
+
+    # fallback to the hardcoded SDK for this wrapper if expected platform directory does not exist.
+    if [[ ! -d "$DEVELOPER_DIR/Platforms/@xcodePlatform@.platform" ]]; then
+        export DEVELOPER_DIR=@fallback_sdk@
+    fi
+
+    # Only mangle DEVELOPER_DIR after resolving the correct value.
+    # This way mangleVarSingle stores the final platform SDK path, not a
+    # polluted value from a cross-compilation peer SDK's setup hook.
+    mangleVarSingle DEVELOPER_DIR ${role_suffixes[@]+"${role_suffixes[@]}"}
 
     # xcbuild needs `SDKROOT` to be the name of the SDK, which it sets in its own wrapper,
     # but compilers expect it to point to the absolute path.
-    export SDKROOT="$DEVELOPER_DIR/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk"
+    export SDKROOT="$DEVELOPER_DIR/Platforms/@xcodePlatform@.platform/Developer/SDKs/@xcodePlatform@.sdk"
+
+    export @darwinMinVersionVariable@=${@darwinMinVersionVariable@:-@darwinMinVersion@}
 fi
