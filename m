From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] pkgs/python/mk-python-derivation: put python in constant list
Date: Tue, 24 Nov 2026 19:50:38 +0000
Message-ID: <592689.patch.db50ac8874b4@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/db50ac8874b41c149593e68a268ed370fcfb42a5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix    | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 3f6f7a158897..d2b5f3cdfbde 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -112,6 +112,9 @@ let
     ensureNewerSourcesForZipFilesHook # move to wheel installer (pip) or builder (setuptools, flit, ...)?
     pythonRemoveTestsDirHook
   ];
+  repropagatedPython = [
+    python
+  ];
   catchConflictHooks = [
     pythonCatchConflictsHook
   ];
@@ -414,12 +417,10 @@ lib.extendMkDerivation {
         validatePythonMatches "propagatedBuildInputs" (
           propagatedBuildInputs ++ getFinalPassthru "dependencies"
         )
-        ++ [
-          # we propagate python even for packages transformed with 'toPythonApplication'
-          # this pollutes the PATH but avoids rebuilds
-          # see https://github.com/NixOS/nixpkgs/issues/170887 for more context
-          python
-        ];
+        # we propagate python even for packages transformed with 'toPythonApplication'
+        # this pollutes the PATH but avoids rebuilds
+        # see https://github.com/NixOS/nixpkgs/issues/170887 for more context
+        ++ repropagatedPython;
 
       inherit __structuredAttrs strictDeps;
 
