From: "Frank Moda" <fmoda3@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebridge-config-ui-x: 5.29.0 -> 5.30.2
Date: Tue, 01 Dec 2026 19:47:11 +0000
Message-ID: <596230.patch.1e85540cbafc@nixpkgs.nixlore.dev>
In-Reply-To: <596230@nixpkgs.nixlore.dev>
References: <596230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596230/commits/1e85540cbafcf6171cee2b4c1d9fefd072dd5d05
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ho/homebridge-config-ui-x/package.nix     | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
index bb09ac046111..ce74880842bf 100644
--- a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
+++ b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
@@ -7,41 +7,48 @@
   npmHooks,
   python3,
   cacert,
+  autoPatchelfHook,
   versionCheckHook,
   nodejs_24,
 }:
 
 buildNpmPackage.override { nodejs = nodejs_24; } (finalAttrs: {
   pname = "homebridge-config-ui-x";
-  version = "5.29.0";
+  version = "5.30.2";
 
   src = fetchFromGitHub {
     owner = "homebridge";
     repo = "homebridge-config-ui-x";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QDvgi7tHS6OAlZ0+ybLemqlMD4a09YqtDs0YBcs+3uA=";
+    hash = "sha256-tBTB90tbq0TiX8g/WTcd7GI8sCwt1VJZrpdTkf6uTIM=";
   };
 
   # Deps hash for the root package
-  npmDepsHash = "sha256-7YhwV+IJsEVxrgir84uP+YwXgovtVxPMCk5Jt57mez8=";
+  npmDepsHash = "sha256-rFSeUY/vr187ydAkXsoKmaklcwCuAp4sN5oxsy1XueA=";
 
   # Deps src and hash for ui subdirectory
   npmDeps_ui = fetchNpmDeps {
     name = "npm-deps-ui";
     src = "${finalAttrs.src}/ui";
-    hash = "sha256-DKDixaXDDovHVnlWvV16p72a3ejMdDsNWaCfUnzMSX0=";
+    hash = "sha256-R0hF6A3WiDm8H/esYNDSMU3kmzRmpZTOTNlcSO7WSOA=";
   };
 
   # Need to also run npm ci in the ui subdirectory
   preBuild = ''
-    # Apply upstream package patch before TypeScript compilation.
-    npm run prepare
-
     # Tricky way to run npmConfigHook multiple times
     (
       source ${npmHooks.npmConfigHook}/nix-support/setup-hook
       npmRoot=ui npmDeps=${finalAttrs.npmDeps_ui} makeCacheWritable= npmConfigHook
     )
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # @angular/build uses sass-embedded, which spawns a prebuilt dart binary
+    # linked against an FHS dynamic loader. Patch it so it runs in the sandbox.
+    for dir in ui/node_modules/sass-embedded-linux-{x64,arm64}/dart-sass; do
+      if [ -d "$dir" ]; then autoPatchelf "$dir"; fi
+    done
+  ''
+  + ''
     # Required to prevent "ng build" from failing due to
     # prompting user for autocompletion
     export CI=true
@@ -58,8 +65,13 @@ buildNpmPackage.override { nodejs = nodejs_24; } (finalAttrs: {
   nativeBuildInputs = [
     python3
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ cacert ];
 
+  # autoPatchelf is only invoked manually in preBuild for sass-embedded; leave
+  # the installed output (prebuilt node-pty binaries, etc.) untouched.
+  dontAutoPatchelf = true;
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
