From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: Add support for bash/zsh completions
Date: Tue, 04 Nov 2025 22:35:12 +0000
Message-ID: <458634.patch.a571ad40db5e@nixpkgs.nixlore.dev>
In-Reply-To: <458634@nixpkgs.nixlore.dev>
References: <458634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458634/commits/a571ad40db5e368b23aa2249512270136e313909
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildstream/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index cd9f2d3a1d1f..b85030c9a0d0 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -10,6 +10,9 @@
   lzip,
   patch,
 
+  # nativeBuildInputs
+  installShellFiles,
+
   # tests
   addBinToPathHook,
   gitMinimal,
@@ -62,6 +65,10 @@ python3Packages.buildPythonApplication rec {
     python3Packages.buildstream-plugins
   ];
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   buildInputs = [
     fuse3
     lzip
@@ -110,6 +117,12 @@ python3Packages.buildPythonApplication rec {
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
 
