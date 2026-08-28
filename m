From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-fast-build: 1.6.0 -> 2.0.1
Date: Fri, 28 Aug 2026 07:50:42 +0000
Message-ID: <557285.patch.c6c28b908555@nixpkgs.nixlore.dev>
In-Reply-To: <557285@nixpkgs.nixlore.dev>
References: <557285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557285/commits/c6c28b9085557179a3e2ac0e53c4c7caf2bc044d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mic92/nix-fast-build/compare/1.6.0...2.0.1

Changelog: https://github.com/Mic92/nix-fast-build/releases/tag/2.0.1
---
 pkgs/by-name/ni/nix-fast-build/package.nix | 48 ++++++++++++----------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ni/nix-fast-build/package.nix b/pkgs/by-name/ni/nix-fast-build/package.nix
index 3b9efeba41d8..9e31137a072a 100644
--- a/pkgs/by-name/ni/nix-fast-build/package.nix
+++ b/pkgs/by-name/ni/nix-fast-build/package.nix
@@ -1,55 +1,61 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   python3Packages,
   nix-eval-jobs,
-  nix-output-monitor,
   nix-update-script,
   bashInteractive,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nix-fast-build";
-  version = "1.6.0";
+  version = "2.0.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nix-fast-build";
     tag = finalAttrs.version;
-    hash = "sha256-PMBbenLBvn/0pSFOhwPVn171Vw7kU5YmBUNDhxllZ7c=";
+    hash = "sha256-VOzpaf8Si/c7B5xXwxZi+i34LKoDaMgPNZbSMZkpXP4=";
   };
 
   build-system = [ python3Packages.setuptools ];
 
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath (
-        [
-          nix-eval-jobs
-          nix-eval-jobs.nix
-          bashInteractive
-        ]
-        ++ lib.optional (lib.meta.availableOn stdenv.buildPlatform nix-output-monitor.compiler) nix-output-monitor
-      )
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      nix-eval-jobs
+      nix-eval-jobs.nix
+      bashInteractive
+    ])
   ];
 
-  # Don't run integration tests as they try to run nix
-  # to build stuff, which we cannot do inside the sandbox.
-  checkPhase = ''
-    PYTHONPATH= $out/bin/nix-fast-build --help
-  '';
+  nativeCheckInputs = with python3Packages; [
+    pyte
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    # The other test files run nix, which fails in the sandbox
+    "tests/test_ci_renderer.py"
+    "tests/test_log_format.py"
+    "tests/test_term.py"
+    "tests/test_tty_renderer.py"
+  ];
+
+  pythonImportsCheck = [ "nix_fast_build" ];
 
   passthru = {
     updateScript = nix-update-script { };
   };
 
   meta = {
-    description = "Combine the power of nix-eval-jobs with nix-output-monitor to speed-up your evaluation and building process";
+    description = "Speed-up your Nix evaluation and building process by running them in parallel";
     homepage = "https://github.com/Mic92/nix-fast-build";
-    changelog = "https://github.com/Mic92/nix-fast-build/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/Mic92/nix-fast-build/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       getchoo
