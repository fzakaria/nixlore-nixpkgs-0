From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] cc-wrapper: iOS platform + deployment target
Date: Tue, 21 Apr 2026 14:27:30 +0000
Message-ID: <512100.patch.02ce8ea88808@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/02ce8ea88808876b8471165ffe8cb1fb0250fbae
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass xcodePlatform and the apple-sdk fallback to the wrapper; export
IPHONEOS_DEPLOYMENT_TARGET for tools invoking the compiler directly.
---
 pkgs/build-support/cc-wrapper/default.nix   | 3 +++
 pkgs/build-support/cc-wrapper/setup-hook.sh | 6 ++++++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 0dacd8b93c53..e53f9512bb76 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -1048,6 +1048,9 @@ stdenvNoCC.mkDerivation {
     # These will become empty strings when not targeting Darwin.
     darwinMinVersion = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersion;
     darwinMinVersionVariable = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersionVariable;
+    xcodePlatform = lib.optionalString targetPlatform.isDarwin (
+      targetPlatform.xcodePlatform or "MacOSX"
+    );
     # Wrapped compilers should do something useful even when no SDK is provided at `DEVELOPER_DIR`.
     ${if stdenvNoCC.targetPlatform.isDarwin && apple-sdk != null then "fallback_sdk" else null} =
       apple-sdk.__spliced.buildTarget or apple-sdk;
diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index 1c8b26061b03..2f8faefb6f2a 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -123,5 +123,11 @@ export CXX${role_post}=@named_cxx@
 : ${NIX_HARDENING_ENABLE="@default_hardening_flags_str@"}
 export NIX_HARDENING_ENABLE
 
+# Export Darwin deployment target like IPHONEOS_DEPLOYMENT_TARGET, so tools
+# invoking the compiler directly see a correct minimum version
+if [[ -n "@darwinMinVersionVariable@" ]]; then
+    export @darwinMinVersionVariable@=${@darwinMinVersionVariable@:-@darwinMinVersion@}
+fi
+
 # No local scope in sourced file
 unset -v role_post
