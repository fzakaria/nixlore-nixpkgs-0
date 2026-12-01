From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple-sdk: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:15:24 +0000
Message-ID: <595872.patch.09db7813e970@nixpkgs.nixlore.dev>
In-Reply-To: <595872@nixpkgs.nixlore.dev>
References: <595872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595872/commits/09db7813e9700ac2234cbe3bd9c19aa7f2e6616c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apple-sdk/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 04a0fdee1e0a..bfdc07acd558 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -6,7 +6,7 @@ in
   lib,
   stdenv,
   stdenvNoCC,
-  substitute,
+  replaceVars,
 
   # Specifies the major version used for the SDK. Uses `hostPlatform.darwinSdkVersion` by default.
   darwinSdkMajorVersion ? lib.versions.major stdenv.hostPlatform.darwinSdkVersion,
@@ -66,13 +66,9 @@ stdenvNoCC.mkDerivation (
       # change often. Once `build-support` is available as a package (or some other mechanism), it should be changed
       # to whatever that replacement is.
       ./setup-hooks/role.bash
-      (substitute {
-        src = ./setup-hooks/sdk-hook.sh;
-        substitutions = [
-          "--subst-var-by"
-          "sdkVersion"
-          (lib.escapeShellArgs (lib.splitVersion sdkVersion))
-        ];
+      (replaceVars ./setup-hooks/sdk-hook.sh {
+        sdkVersion = lib.escapeShellArgs (lib.splitVersion sdkVersion);
+        out = null;
       })
     ];
 
