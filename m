From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove misusses of env and $TMPDIR
Date: Sat, 22 Aug 2026 03:41:13 +0000
Message-ID: <555283.patch.059ae5cdba9e@nixpkgs.nixlore.dev>
In-Reply-To: <555283@nixpkgs.nixlore.dev>
References: <555283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555283/commits/059ae5cdba9e3aa5afd2089cc65a34e4ce8abae3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graphrag/default.nix    | 4 +++-
 pkgs/development/python-modules/graspologic/default.nix | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graphrag/default.nix b/pkgs/development/python-modules/graphrag/default.nix
index b6cfe85c613c..b0dd919cefb7 100644
--- a/pkgs/development/python-modules/graphrag/default.nix
+++ b/pkgs/development/python-modules/graphrag/default.nix
@@ -96,7 +96,9 @@ buildPythonPackage rec {
   ++ fnllm.optional-dependencies.azure
   ++ fnllm.optional-dependencies.openai;
 
-  env.NUMBA_CACHE_DIR = "$TMPDIR";
+  preInstallCheck = ''
+    export NUMBA_CACHE_DIR=$(mktemp -d)
+  '';
 
   pythonImportsCheck = [ "graphrag" ];
 
diff --git a/pkgs/development/python-modules/graspologic/default.nix b/pkgs/development/python-modules/graspologic/default.nix
index 4b47a2761fff..dc96a25ab16e 100644
--- a/pkgs/development/python-modules/graspologic/default.nix
+++ b/pkgs/development/python-modules/graspologic/default.nix
@@ -86,7 +86,9 @@ buildPythonPackage rec {
     umap-learn
   ];
 
-  env.NUMBA_CACHE_DIR = "$TMPDIR";
+  preInstallCheck = ''
+    export NUMBA_CACHE_DIR=$(mktemp -d)
+  '';
 
   nativeCheckInputs = [
     pytestCheckHook
