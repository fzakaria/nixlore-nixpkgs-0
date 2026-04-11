From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datalad: 1.3.4 -> 1.4.1
Date: Sat, 11 Apr 2026 22:53:17 +0000
Message-ID: <509111.patch.fd7789497293@nixpkgs.nixlore.dev>
In-Reply-To: <509111@nixpkgs.nixlore.dev>
References: <509111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509111/commits/fd7789497293ff69fcd64c8b38d0af729fdd2e83
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 6bad8d875948..fdbd54b73d86 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -4,7 +4,6 @@
   setuptools,
   stdenv,
   fetchFromGitHub,
-  pythonAtLeast,
   installShellFiles,
   git,
   versioneer,
@@ -48,14 +47,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datalad";
-  version = "1.3.4";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = "datalad";
     tag = finalAttrs.version;
-    hash = "sha256-5PAHHN+dgMAxqUZn3vXWsoesw3lQMy6Q8nUJYa4SofM=";
+    # WIP: Investigating hash mismatch between platforms
+    hash = "sha256-Ora0M904rSJ0rfrwwgPuw3or3I49lO1PSyYC2Cedpkg=";
   };
 
   postPatch = ''
@@ -121,7 +121,14 @@ buildPythonPackage (finalAttrs: {
       --prefix PYTHONPATH : "$PYTHONPATH"
   '';
 
+  # Datalad moved to a pytest plugin in 1.4.0, and pytest fails with ImportPathMismatchError.
+  # Removing `datald` and setting `PY_IGNORE_IMPORTMISMATCH=1` works around the issue.
+  # (Their expectation is you'll install datalad in a virtual environment before testing it.)
+
+  # TODO Build plugin in a `let` and apply as plugin.
   preCheck = ''
+    rm -r datalad
+    export PY_IGNORE_IMPORTMISMATCH=1
     export HOME=$TMPDIR
     export DATALAD_TESTS_NONETWORK=1
     export PATH="$PATH:$out/bin"
