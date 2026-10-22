From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.typer: fix test_file_error with many xdist workers
Date: Thu, 22 Oct 2026 06:50:51 +0000
Message-ID: <577207.patch.7b68a3f2a31c@nixpkgs.nixlore.dev>
In-Reply-To: <577207@nixpkgs.nixlore.dev>
References: <577207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577207/commits/7b68a3f2a31ce670db7bc8b5a48f3c09c5dcb258
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_file_error checks that the tmp_path file name appears in the error
panel. From pytest-xdist worker gw10 onwards the path is one character
longer, and rich wraps it at the default 80 columns in the middle of
"cannot-open.txt", so the check fails whenever the build has 11 or more
cores. Hydra builds with 2 workers, which is why it passes there.

Upstream's scripts/test.sh sets TERMINAL_WIDTH=3000 before running
pytest; do the same.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/typer/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index cc8c577597c0..ab4c0454a754 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -65,10 +65,17 @@ buildPythonPackage rec {
     procps
   ];
 
-  preCheck = ''
+  preCheck =
     # Fix "No module named 'tests'" error in tests/test_types_file.py::test_binary_stderr
-    export PYTHONPATH="$PWD:$PYTHONPATH"
-  '';
+    ''
+      export PYTHONPATH="$PWD:$PYTHONPATH"
+    ''
+    # Match upstream's scripts/test.sh. Otherwise rich wraps output at 80 columns, and
+    # test_file_error fails with 11 or more xdist workers (popen-gw10 and up), whose longer tmp_path
+    # gets split mid-name.
+    + ''
+      export TERMINAL_WIDTH=3000
+    '';
 
   pythonImportsCheck = [ "typer" ];
 
