From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qnapstats: 0.6.0 -> 0.6.2
Date: Tue, 27 Oct 2026 23:59:07 +0000
Message-ID: <579855.patch.79fa88c94e32@nixpkgs.nixlore.dev>
In-Reply-To: <579855@nixpkgs.nixlore.dev>
References: <579855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579855/commits/79fa88c94e32915ac4347709b56a12f64853b6c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/colinodell/python-qnapstats/compare/0.6.0...0.6.2

Changelog: https://github.com/colinodell/python-qnapstats/releases/tag/0.6.2
---
 .../python-modules/qnapstats/default.nix           | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/qnapstats/default.nix b/pkgs/development/python-modules/qnapstats/default.nix
index a59fd07c99a1..30c27dd3b6d9 100644
--- a/pkgs/development/python-modules/qnapstats/default.nix
+++ b/pkgs/development/python-modules/qnapstats/default.nix
@@ -11,21 +11,16 @@
 
 buildPythonPackage rec {
   pname = "qnapstats";
-  version = "0.6.0";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colinodell";
     repo = "python-qnapstats";
     tag = version;
-    hash = "sha256-4zGCMwuPL9QFVLgyZ6/aV9YBQJBomPkX34C7ULEd4Fw=";
+    hash = "sha256-UoG0hHZdfXmVZPckyilWQX5YbxS1Xd+ngv09XJEm64o=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "version='0.4.0'" "version='${version}'"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -35,11 +30,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ responses ];
 
-  # File "/build/source/tests/test-models.py", line 124, in <module>
-  #   assert json.dumps(qnap.get_system_stats(), sort_keys=True) == systemstats
-  # https://github.com/colinodell/python-qnapstats/issues/104
-  doCheck = false;
-
   checkPhase = ''
     runHook preCheck
 
