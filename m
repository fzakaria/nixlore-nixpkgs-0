From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] build-support/cc-wrapper: avoid optionalAttrs
Date: Tue, 28 Apr 2026 18:16:28 +0000
Message-ID: <514494.patch.6f382b5904e5@nixpkgs.nixlore.dev>
In-Reply-To: <514494@nixpkgs.nixlore.dev>
References: <514494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514494/commits/6f382b5904e5af775db5791f482fa6769f9affa3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 25 ++++++++++++-----------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 10175e91a070..198f8d0fbc1e 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -451,13 +451,14 @@ stdenvNoCC.mkDerivation {
     inherit nixSupport;
 
     inherit defaultHardeningFlags;
+
+    # So gccgo looks more like go for buildGoModule
+    ${if cc.langGo or false then "GOOS" else null} = targetPlatform.go.GOOS;
+    ${if cc.langGo or false then "GOARCH" else null} = targetPlatform.go.GOARCH;
+    ${if cc.langGo or false then "GOARM" else null} = targetPlatform.go.GOARM;
+    ${if cc.langGo or false then "CGO_ENABLED" else null} = 1;
   }
   // optionalAttrs cc.langGo or false {
-    # So gccgo looks more like go for buildGoModule
-
-    inherit (targetPlatform.go) GOOS GOARCH GOARM;
-
-    CGO_ENABLED = 1;
   };
 
   dontBuild = true;
@@ -993,14 +994,14 @@ stdenvNoCC.mkDerivation {
     inherit darwinPlatformForCC;
     default_hardening_flags_str = toString defaultHardeningFlags;
     inherit useMacroPrefixMap;
-  }
-  // lib.mapAttrs (_: lib.optionalString targetPlatform.isDarwin) {
-    # These will become empty strings when not targeting Darwin.
-    inherit (targetPlatform) darwinMinVersion darwinMinVersionVariable;
-  }
-  // lib.optionalAttrs (stdenvNoCC.targetPlatform.isDarwin && apple-sdk != null) {
+
     # Wrapped compilers should do something useful even when no SDK is provided at `DEVELOPER_DIR`.
-    fallback_sdk = apple-sdk.__spliced.buildTarget or apple-sdk;
+    ${if targetPlatform.isDarwin && apple-sdk != null then "fallback_sdk" else null} =
+      apple-sdk.__spliced.buildTarget or apple-sdk;
+
+    # These will become empty strings when not targeting Darwin.
+    darwinMinVersion = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersion;
+    darwinMinVersionVariable = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersionVariable;
   };
 
   meta =
