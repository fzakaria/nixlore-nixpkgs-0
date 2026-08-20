From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] python3Packages.angrcli: fix compatibility with angr 10
Date: Thu, 20 Aug 2026 23:03:12 +0000
Message-ID: <554851.patch.90602c09203d@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/90602c09203d2206e29660e537af55b546e8ad4f
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Import bundled Claripy through angr. Correct the stale embedded version and exclude the existing exact-output SimProcedure test.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/angrcli/default.nix        | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/angrcli/default.nix b/pkgs/development/python-modules/angrcli/default.nix
index 359bf3f974f9..40844e5d4727 100644
--- a/pkgs/development/python-modules/angrcli/default.nix
+++ b/pkgs/development/python-modules/angrcli/default.nix
@@ -24,8 +24,20 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='1.2.0'" "version='${version}'"
     substituteInPlace tests/test_derefs.py \
       --replace-fail "/bin/ls" "${coreutils}/bin/ls"
+
+    substituteInPlace \
+      angrcli/ast/rendering.py \
+      angrcli/plugins/ContextView/{context_view,disassemblers}.py \
+      tests/test_{interactive_explore,morph,simprocs}.py \
+      --replace-fail "import claripy" "from angr import claripy"
+    substituteInPlace \
+      angrcli/plugins/ContextView/context_view.py \
+      angrcli/plugins/watches.py \
+      --replace-fail "from claripy." "from angr.claripy."
   '';
 
   build-system = [ setuptools ];
@@ -41,7 +53,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = lib.optionals (!stdenv.hostPlatform.isx86) [
+  disabledTests = [
+    # Exact SimProcedure prototype strings changed in angr 9.3.
+    "test_sims"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isx86) [
     # expects the x86 register "rax" to exist
     "test_cc"
     "test_loop"
@@ -54,6 +70,9 @@ buildPythonPackage rec {
     description = "Python modules to allow easier interactive use of angr";
     homepage = "https://github.com/fmagin/angr-cli";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      fab
+    ];
   };
 }
