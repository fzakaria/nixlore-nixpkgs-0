From: "Ogulcan Celik" <ogulcancelik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herdr: fix darwin build
Date: Sat, 27 Jun 2026 12:49:01 +0000
Message-ID: <536027.patch.4951aa5fd3bf@nixpkgs.nixlore.dev>
In-Reply-To: <536027@nixpkgs.nixlore.dev>
References: <536027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536027/commits/4951aa5fd3bfdf086002d13553eaa72182e4a72e
X-GitHub-Login: ogulcancelik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: custom harness (GPT-5.5)
---
 pkgs/by-name/he/herdr/package.nix | 38 ++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
index 8b6971264498..774d70e8c193 100644
--- a/pkgs/by-name/he/herdr/package.nix
+++ b/pkgs/by-name/he/herdr/package.nix
@@ -1,11 +1,36 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
+  writeShellScriptBin,
   zig_0_15,
   nix-update-script,
+  apple-sdk,
+  cctools,
 }:
 
+let
+  useDarwinSdkTools = stdenv.buildPlatform.isDarwin && stdenv.hostPlatform.isDarwin;
+  darwinSdkRoot = "${apple-sdk}/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk";
+  darwinDeveloperDir = "${apple-sdk}/Platforms/MacOSX.platform/Developer";
+  darwinXcodeSelect = writeShellScriptBin "xcode-select" ''
+    if [ "$1" = "--print-path" ]; then
+      echo ${lib.escapeShellArg darwinDeveloperDir}
+      exit 0
+    fi
+    echo "unsupported xcode-select invocation: $*" >&2
+    exit 1
+  '';
+  darwinXcrun = writeShellScriptBin "xcrun" ''
+    if [ "$1" = "--sdk" ] && [ "$3" = "--show-sdk-path" ]; then
+      echo ${lib.escapeShellArg darwinSdkRoot}
+      exit 0
+    fi
+    echo "unsupported xcrun invocation: $*" >&2
+    exit 1
+  '';
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr";
   version = "0.7.0";
@@ -28,7 +53,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-pgGu8+NwvFcj6SrN4VaTHLeHdA7QY731ctyrHZwgFAc=";
   };
 
-  nativeBuildInputs = [ zig_0_15.hook ];
+  nativeBuildInputs = [
+    zig_0_15.hook
+  ]
+  ++ lib.optionals useDarwinSdkTools [
+    cctools
+    darwinXcodeSelect
+    darwinXcrun
+  ];
+
+  env = lib.optionalAttrs useDarwinSdkTools {
+    SDKROOT = darwinSdkRoot;
+  };
 
   # Upstream binary tests are renamed, added, or changed between releases and
   # depend on host process details, so Nix-only patches for them are brittle.
