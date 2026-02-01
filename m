From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] ci: add typecheck-ci-scripts check
Date: Sun, 01 Feb 2026 05:29:47 +0000
Message-ID: <485846.patch.f13e4693c6e4@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846/commits/f13e4693c6e455f417ab3855c27a81ea3ef78065
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a Nix derivation that runs TypeScript type checking on the
ci/github-script JavaScript files. This ensures type errors are caught
in CI, not just locally.

The check is defined in ci/github-script/default.nix and exposed via:
- `nix-build ci -A typecheck-ci-scripts`
- `typecheck-ci-scripts` command in the development shell (via passthru.driver)
---
 ci/README.md                 |  4 ++++
 ci/default.nix               |  1 +
 ci/github-script/README.md   | 17 +++++++++++---
 ci/github-script/default.nix | 43 ++++++++++++++++++++++++++++++++++++
 shell.nix                    | 10 +++++----
 5 files changed, 68 insertions(+), 7 deletions(-)
 create mode 100644 ci/github-script/default.nix

diff --git a/ci/README.md b/ci/README.md
index be0e8e4c4fca..e7af768237f5 100644
--- a/ci/README.md
+++ b/ci/README.md
@@ -18,6 +18,10 @@ The goal is to eventually have all GitHub specific code in `ci/github-script` an
 A lot of code has already been migrated, but some Bash code still remains.
 New CI features need to be introduced in JavaScript, not Bash.
 
+The JavaScript code is type-checked using TypeScript.
+Run `nix-build ci -A typecheck-ci-scripts` or use `typecheck-ci-scripts` from the repository's `nix-shell`.
+See [`ci/github-script/README.md`](./github-script/README.md) for more details.
+
 ## Nixpkgs merge bot
 
 The Nixpkgs merge bot empowers package maintainers by enabling them to merge PRs related to their own packages.
diff --git a/ci/default.nix b/ci/default.nix
index 540a0faea0ab..b444858872e8 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -168,6 +168,7 @@ in
 rec {
   inherit pkgs fmt;
   codeownersValidator = pkgs.callPackage ./codeowners-validator { };
+  typecheck-ci-scripts = pkgs.callPackage ./github-script { };
 
   # FIXME(lf-): it might be useful to test other Nix implementations
   # (nixVersions.stable and Lix) here somehow at some point to ensure we don't
diff --git a/ci/github-script/README.md b/ci/github-script/README.md
index 8386d82bc95e..9df6a209f707 100644
--- a/ci/github-script/README.md
+++ b/ci/github-script/README.md
@@ -18,12 +18,23 @@ Run `./run labels OWNER REPO`, where OWNER is your username or "NixOS" and REPO
 
 ## Type checking
 
-The JavaScript files can be type-checked using TypeScript with `--checkJs`. This catches common bugs like using `Set.length` instead of `Set.size`, undeclared variables, and mismatched function signatures.
+The JavaScript files are type-checked using TypeScript with `--checkJs`. This catches common bugs like using `Set.length` instead of `Set.size`, undeclared variables, and mismatched function signatures.
 
-To run the type checker:
+To run the type checker from the repository root:
+
+```
+nix-build ci -A typecheck-ci-scripts
+```
+
+Or use the `typecheck-ci-scripts` command from this folder's development shell:
+
+```
+typecheck-ci-scripts
+```
+
+For interactive development, enter `nix-shell` in this directory and run:
 
 ```
-nix-shell
 tsc --project jsconfig.json
 ```
 
diff --git a/ci/github-script/default.nix b/ci/github-script/default.nix
new file mode 100644
index 000000000000..65a71edceae1
--- /dev/null
+++ b/ci/github-script/default.nix
@@ -0,0 +1,43 @@
+# Type check the CI scripts in ci/github-script using TypeScript
+{
+  importNpmLock,
+  nodejs,
+  runCommand,
+  writeShellScriptBin,
+}:
+let
+  npmDeps = importNpmLock.buildNodeModules {
+    npmRoot = ./.;
+    inherit nodejs;
+  };
+
+  # Files from ci/ that are referenced by the scripts
+  parentFiles = {
+    "supportedBranches.js" = ../supportedBranches.js;
+  };
+in
+runCommand "typecheck-ci-scripts"
+  {
+    nativeBuildInputs = [ nodejs ];
+    passthru.driver = writeShellScriptBin "typecheck-ci-scripts" ''
+      nix-build --no-out-link "$@" \
+        ${toString ./..} -A typecheck-ci-scripts
+    '';
+  }
+  ''
+    # Set up directory structure matching the source layout
+    mkdir -p github-script
+    cp -r ${./.}/* github-script/
+    chmod -R u+w github-script
+    ln -s ${npmDeps}/node_modules github-script/node_modules
+
+    # Copy files from ci/ that are referenced by the scripts
+    ${builtins.concatStringsSep "\n" (
+      builtins.attrValues (builtins.mapAttrs (name: path: "cp ${path} ${name}") parentFiles)
+    )}
+
+    cd github-script
+    node node_modules/typescript/bin/tsc --project jsconfig.json
+    echo "typecheck-ci-scripts: ok"
+    touch $out
+  ''
diff --git a/shell.nix b/shell.nix
index 4d8043f431b5..ca38df784350 100644
--- a/shell.nix
+++ b/shell.nix
@@ -16,7 +16,7 @@
   nixpkgs ? null,
 }:
 let
-  inherit (import ./ci { inherit nixpkgs system; }) pkgs fmt;
+  inherit (import ./ci { inherit nixpkgs system; }) pkgs fmt typecheck-ci-scripts;
 
   # For `nix-shell -A hello`
   curPkgs = removeAttrs (import ./. { inherit system; }) [
@@ -31,12 +31,14 @@ curPkgs
   inputsFrom = [
     fmt.shell
   ];
-  packages = with pkgs; [
+  packages = [
     # Helper to review Nixpkgs PRs
     # See CONTRIBUTING.md
-    nixpkgs-reviewFull
+    pkgs.nixpkgs-reviewFull
     # Command-line utility for working with GitHub
     # Used by nixpkgs-review to fetch eval results
-    gh
+    pkgs.gh
+    # Type check CI scripts
+    typecheck-ci-scripts.passthru.driver
   ];
 }
