From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: Add support for bash/zsh completions
Date: Sun, 23 Nov 2025 23:35:33 +0000
Message-ID: <464411.patch.917358f6ea09@nixpkgs.nixlore.dev>
In-Reply-To: <464411@nixpkgs.nixlore.dev>
References: <464411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464411/commits/917358f6ea09fbabdcb7c1551db7d98aff1056f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a571ad40db5e368b23aa2249512270136e313909)
---
 pkgs/by-name/bu/buildstream/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 652bb70ede84..ab958b32b102 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -11,6 +11,9 @@
   lzip,
   patch,
 
+  # nativeBuildInputs
+  installShellFiles,
+
   # tests
   addBinToPathHook,
   gitMinimal,
@@ -75,6 +78,10 @@ python3Packages.buildPythonApplication rec {
     python3Packages.buildstream-plugins
   ];
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   buildInputs = [
     fuse3
     lzip
@@ -127,6 +134,12 @@ python3Packages.buildPythonApplication rec {
     "tests/internals/cascache.py"
   ];
 
+  postInstall = ''
+    installShellCompletion --cmd bst \
+      --bash src/buildstream/data/bst \
+      --zsh src/buildstream/data/zsh/_bst
+  '';
+
   versionCheckProgram = "${placeholder "out"}/bin/bst";
   versionCheckProgramArg = "--version";
 
