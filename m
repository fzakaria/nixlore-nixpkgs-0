From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixpkgs-manual: implement devmode using conveyorbelt
Date: Fri, 04 Dec 2026 12:55:06 +0000
Message-ID: <597489.patch.6d22ca13ac4e@nixpkgs.nixlore.dev>
In-Reply-To: <597489@nixpkgs.nixlore.dev>
References: <597489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597489/commits/6d22ca13ac4eeb65192f1689453ee5ea66847e1d
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore                  |  1 +
 doc/README.md               |  3 +--
 doc/doc-support/package.nix | 16 +++++++++++-----
 3 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/.gitignore b/.gitignore
index 4792063f47d8..fb7d74dfbe28 100644
--- a/.gitignore
+++ b/.gitignore
@@ -10,6 +10,7 @@
 .helix/
 outputs/
 result-*
+result.tmp-*
 result
 repl-result-*
 tags
diff --git a/doc/README.md b/doc/README.md
index 38527ae0390e..ee28c1efbedd 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -33,8 +33,7 @@ $ nix-shell
 
 ### Live preview
 
-Within the developer environment, run [`devmode`](../pkgs/by-name/de/devmode/README.md) for a live preview while editing the manual.
-If the `nixos-render-docs` source-code changes, `devmode` must be restarted.
+Within the developer environment, run `devmode` for a live preview while editing the manual.
 
 ### Building the docs
 
diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 5533a4ca38c9..69ed683e34e3 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -5,11 +5,12 @@
   lib,
   stdenvNoCC,
   callPackage,
-  devmode,
+  conveyorbelt,
   mkShellNoCC,
   documentation-highlighter,
   nixos-render-docs,
   nixos-render-docs-redirects,
+  writeShellApplication,
   writeShellScriptBin,
   nixpkgs ? { },
   markdown-code-runner,
@@ -157,15 +158,20 @@ stdenvNoCC.mkDerivation (
 
       shell =
         let
-          devmode' = devmode.override {
-            buildArgs = toString ../.;
-            open = "/share/doc/nixpkgs/index.html";
+          devmode = writeShellApplication {
+            name = "devmode";
+            runtimeInputs = [ conveyorbelt ];
+            text = ''
+              set -x
+              conveyorbelt result/share/doc/nixpkgs -- nix-build
+            '';
           };
           nixos-render-docs-redirects' = writeShellScriptBin "redirects" ''${lib.getExe nixos-render-docs-redirects} --file '${toString ../redirects.json}' "$@"'';
         in
         mkShellNoCC {
           packages = [
-            devmode'
+            devmode
+            conveyorbelt
             nixos-render-docs-redirects'
             markdown-code-runner
           ];
