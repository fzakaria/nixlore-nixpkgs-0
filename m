From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.panphon: fix build
Date: Wed, 25 Nov 2026 21:00:01 +0000
Message-ID: <593279.patch.2c9202a425f2@nixpkgs.nixlore.dev>
In-Reply-To: <593279@nixpkgs.nixlore.dev>
References: <593279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593279/commits/2c9202a425f295fb7853b54d74d6d1e7a43e46ea
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/panphon/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/panphon/default.nix b/pkgs/development/python-modules/panphon/default.nix
index 549979b0d7db..8beb78e84b13 100644
--- a/pkgs/development/python-modules/panphon/default.nix
+++ b/pkgs/development/python-modules/panphon/default.nix
@@ -3,8 +3,6 @@
   buildPythonPackage,
   fetchPypi,
 
-  unittestCheckHook,
-
   setuptools,
 
   unicodecsv,
@@ -41,11 +39,8 @@ buildPythonPackage (finalAttrs: {
     levenshtein # need for align_wordlists.py script
   ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  unittestFlags = [
-    "--start-directory=test"
-  ];
+  # Tests are not included in the PyPI distribution and the git repo does not have tagged releases
+  doCheck = false;
 
   pythonImportsCheck = [
     "panphon"
