From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildstream: fix tests/internals/cascache.py sandbox shebang
Date: Fri, 18 Sep 2026 22:23:03 +0000
Message-ID: <564730.patch.82468e01a35b@nixpkgs.nixlore.dev>
In-Reply-To: <564730@nixpkgs.nixlore.dev>
References: <564730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564730/commits/82468e01a35b4ad6624e9ceb2d96ff6f86032d2c
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dummy buildbox-casd scripts these tests spawn use a
`#!/usr/bin/env sh` shebang. `/usr/bin/env` doesn't exist inside the
Nix build sandbox (no FHS paths), so exec of the script fails with
FileNotFoundError before it ever runs. Rewrite the shebang to an
absolute store path via runtimeShell in postPatch, and drop the
disabledTestPaths exclusion for the whole file now that all four
tests pass.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/bu/buildstream/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 4fac8d5fdf28..686fcc2d5f73 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -3,6 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   gitUpdater,
+  runtimeShell,
 
   # buildInputs
   buildbox,
@@ -72,6 +73,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     patch
   ];
 
+  # The dummy buildbox-casd scripts spawned by tests/internals/cascache.py use
+  # an `/usr/bin/env sh` shebang, which doesn't exist in the Nix build sandbox.
+  postPatch = ''
+    substituteInPlace tests/internals/cascache.py \
+      --replace-fail '#!/usr/bin/env sh' '#!${runtimeShell}'
+  '';
+
   pythonImportsCheck = [ "buildstream" ];
 
   nativeCheckInputs = [
@@ -99,11 +107,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_custom_transform_source"
   ];
 
-  disabledTestPaths = [
-    # FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tmp/popen-gw1/test_report_when_cascache_exit0/buildbox-casd'
-    "tests/internals/cascache.py"
-  ];
-
   postInstall = ''
     installShellCompletion --cmd bst \
       --bash src/buildstream/data/bst \
