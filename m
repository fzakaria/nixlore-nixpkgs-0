From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] t3code: bake T3 Connect public identifiers into the web client
Date: Mon, 24 Aug 2026 02:05:23 +0000
Message-ID: <555921.patch.f3f38d66b3ad@nixpkgs.nixlore.dev>
In-Reply-To: <555921@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921/commits/f3f38d66b3ad261b0faa1bc5e97266ba7bd6d395
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retain the public production identifiers and desktop URL registration
on the current 0.1.6 nixpkgs package.

Assisted-by: ChatGPT (GPT-6)
---
 pkgs/by-name/t3/t3code/package.nix   | 23 ++++++++++++++++++-----
 pkgs/by-name/t3/t3code/unwrapped.nix |  9 ++++++++-
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index a380fbeee98a..ae3a7eb3f50f 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -3,6 +3,9 @@
   callPackage,
   symlinkJoin,
   makeBinaryWrapper,
+  stdenv,
+  desktop-file-utils,
+  xdg-utils,
   enableAzureDevOps ? false,
   azure-cli,
   azure-cli-extensions,
@@ -62,6 +65,12 @@ let
       "--set-default"
       "T3CODE_RESOURCE_MONITOR_PATH"
       (lib.getExe t3code-resource-monitor)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath [ desktop-file-utils xdg-utils ])
     ];
 
 in
@@ -75,11 +84,15 @@ symlinkJoin {
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  postBuild = lib.optionalString (wrapperArgs != [ ]) ''
-    for program in "$out/bin"/*; do
-      wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs}
-    done
-  '';
+  postBuild =
+    lib.optionalString (wrapperArgs != [ ]) ''
+      for program in "$out/bin"/*; do
+        wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs}
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram "$out/bin/t3code-desktop" --set T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop"
+    '';
 
   passthru = {
     unwrapped = t3code-unwrapped;
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 2c083c7fbc8f..5db8225f3516 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -1,6 +1,7 @@
 {
   cctools,
   copyDesktopItems,
+  desktop-file-utils,
   electron_44,
   fetchFromGitHub,
   installShellFiles,
@@ -19,6 +20,7 @@
   stdenv,
   writeDarwinBundle,
   xcbuild,
+  xdg-utils,
   fetchPnpmDeps,
   pnpm_12,
   pnpmConfigHook,
@@ -62,6 +64,9 @@ stdenv.mkDerivation (
       mkdir -p .generated/third-party-licenses/spdx/v3.28.0
       cp ${spdx-license-list-data.json}/json/details/*.json \
         .generated/third-party-licenses/spdx/v3.28.0
+
+      # The public identifiers are baked into the web client at build time.
+      cp .env.example .env
     '';
 
     nativeBuildInputs = [
@@ -176,7 +181,8 @@ stdenv.mkDerivation (
 
       makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
         --add-flags "$out"/libexec/t3code/apps/desktop \
-        --inherit-argv0
+        --inherit-argv0 \
+        ${lib.optionalString stdenv.hostPlatform.isLinux ''--prefix PATH : "${lib.makeBinPath [ desktop-file-utils xdg-utils ]}"''}
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # node-pty tries to chmod this helper at runtime, but the Nix store is
@@ -229,6 +235,7 @@ stdenv.mkDerivation (
         icon = "t3code";
         startupWMClass = "t3code";
         categories = [ "Development" ];
+        mimeTypes = [ "x-scheme-handler/t3code" ];
       })
     ];
 
