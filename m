From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.solidpython2: fix tests
Date: Sat, 24 Oct 2026 21:35:02 +0000
Message-ID: <578512.patch.0edaaf6f1b06@nixpkgs.nixlore.dev>
In-Reply-To: <578512@nixpkgs.nixlore.dev>
References: <578512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578512/commits/0edaaf6f1b06a9f98eb3eb15aaf392a6b5c5d17c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patched examples test reads the source path from $src in the
environment, which isn't exported since buildPythonPackage enables
__structuredAttrs by default. Pass it explicitly.

https://hydra.nixos.org/build/349733819

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/solidpython2/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/solidpython2/default.nix b/pkgs/development/python-modules/solidpython2/default.nix
index 6b59ba0eb0e2..534e7e711bff 100644
--- a/pkgs/development/python-modules/solidpython2/default.nix
+++ b/pkgs/development/python-modules/solidpython2/default.nix
@@ -37,7 +37,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "solid2" ];
   checkPhase = ''
     runHook preCheck
-    python $TMPDIR/source/tests/run_tests.py
+    # the tests read $src from the environment, which structuredAttrs doesn't export
+    src="$src" python $TMPDIR/source/tests/run_tests.py
     runHook postCheck
   '';
 
