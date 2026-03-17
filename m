From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.chenglou92.rescript-vscode: 1.62.0 -> 1.72.0
Date: Tue, 17 Mar 2026 04:22:44 +0000
Message-ID: <500625.patch.9e1f98f15ea6@nixpkgs.nixlore.dev>
In-Reply-To: <500625@nixpkgs.nixlore.dev>
References: <500625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500625/commits/9e1f98f15ea641391a09e42d2e448002c2f99e19
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chenglou92.rescript-vscode/default.nix    | 81 ++++++++++++++++---
 .../rescript-editor-analysis.nix              | 44 ----------
 .../re/rescript-language-server/package.nix   |  2 +-
 3 files changed, 70 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix

diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
index be00fdce3e53..1c6eaffae727 100644
--- a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
@@ -2,18 +2,51 @@
   lib,
   stdenv,
   vscode-utils,
-  callPackage,
+  ocamlPackages,
+  fetchFromGitHub,
+  _experimental-update-script-combinators,
+  nix-update-script,
 }:
 let
-  extVersion = "1.62.0";
-  rescript-editor-analysis = callPackage ./rescript-editor-analysis.nix { };
+  version = "1.72.0";
 
-  # Ensure the versions match
-  version =
-    if rescript-editor-analysis.version == extVersion then
-      rescript-editor-analysis.version
-    else
-      throw "analysis and extension versions must match";
+  rescript-editor-analysis = ocamlPackages.buildDunePackage (finalAttrs: {
+    pname = "analysis";
+    inherit version;
+
+    minimalOCamlVersion = "4.10";
+
+    src = fetchFromGitHub {
+      owner = "rescript-lang";
+      repo = "rescript-vscode";
+      tag = finalAttrs.version;
+      hash = "sha256-bGCQ/HC6ItQMR0v0wLsF9pNX/Y1sBnp7E+Am0flWhGk=";
+    };
+
+    strictDeps = true;
+    nativeBuildInputs = [
+      ocamlPackages.cppo
+    ];
+
+    passthru.updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "([0-9]+\\.[0-9]+\\.[0-9]+)"
+      ];
+    };
+
+    meta = {
+      description = "Analysis binary for the ReScript VSCode plugin";
+      homepage = "https://github.com/rescript-lang/rescript-vscode";
+      changelog = "https://github.com/rescript-lang/rescript-vscode/releases/tag/${finalAttrs.version}";
+      maintainers = with lib.maintainers; [
+        jayesh-bhoot
+        RossSmyth
+      ];
+      license = lib.licenses.mit;
+      mainProgram = "rescript-editor-analysis";
+    };
+  });
 
   arch =
     if stdenv.hostPlatform.isLinux then
@@ -33,15 +66,39 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-yUAhysTM9FXo9ZAzrto+tnjnofIUEQAGBg3tjIainrY=";
   };
 
-  # For rescript-language-server
-  passthru.rescript-editor-analysis = rescript-editor-analysis;
-
   strictDeps = true;
   postPatch = ''
     rm -r ${analysisDir}
     ln -s ${rescript-editor-analysis}/bin ${analysisDir}
   '';
 
+  passthru = {
+    # For rescript-language-server
+    inherit rescript-editor-analysis;
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        attrPath = "vscode-extensions.chenglou92.rescript-vscode.rescript-editor-analysis";
+        extraArgs = [
+          "--version-regex"
+          "([0-9]+\\.[0-9]+\\.[0-9]+)"
+        ];
+      })
+      (nix-update-script {
+        extraArgs = [
+          "--version"
+          "skip"
+        ];
+      })
+      (nix-update-script {
+        attrPath = "rescript-language-server";
+        extraArgs = [
+          "--version"
+          "skip"
+        ];
+      })
+    ];
+  };
+
   meta = {
     description = "Official VSCode plugin for ReScript";
     homepage = "https://github.com/rescript-lang/rescript-vscode";
diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
deleted file mode 100644
index eb54c2761c67..000000000000
--- a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  nix-update-script,
-  ocamlPackages,
-}:
-
-ocamlPackages.buildDunePackage (finalAttrs: {
-  pname = "analysis";
-  version = "1.62.0";
-
-  minimalOCamlVersion = "4.10";
-
-  src = fetchFromGitHub {
-    owner = "rescript-lang";
-    repo = "rescript-vscode";
-    tag = finalAttrs.version;
-    hash = "sha256-Tox5Qq0Kpqikac90sQww2cGr9RHlXnVy7GMnRA18CoA=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    ocamlPackages.cppo
-  ];
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "([0-9]+\\.[0-9]+\\.[0-9]+)"
-    ];
-  };
-
-  meta = {
-    description = "Analysis binary for the ReScript VSCode plugin";
-    homepage = "https://github.com/rescript-lang/rescript-vscode";
-    changelog = "https://github.com/rescript-lang/rescript-vscode/releases/tag/${finalAttrs.version}";
-    maintainers = with lib.maintainers; [
-      jayesh-bhoot
-      RossSmyth
-    ];
-    license = lib.licenses.mit;
-    mainProgram = "rescript-editor-analysis";
-  };
-})
diff --git a/pkgs/by-name/re/rescript-language-server/package.nix b/pkgs/by-name/re/rescript-language-server/package.nix
index 143d0ffc0211..a0163b26adcf 100644
--- a/pkgs/by-name/re/rescript-language-server/package.nix
+++ b/pkgs/by-name/re/rescript-language-server/package.nix
@@ -29,7 +29,7 @@ buildNpmPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/server";
 
-  npmDepsHash = "sha256-Qi41qDJ0WR0QWw7guhuz1imT51SqI7mORGjNbmZWnio";
+  npmDepsHash = "sha256-ossX/zc9/gQgHmdB6sQzG/w1zYFbskAFCkzCberbNf8=";
 
   strictDeps = true;
   nativeBuildInputs = [ esbuild ];
