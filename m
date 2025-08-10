From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.daltonlens: drop superfluous setuptools-git dependency
Date: Sun, 10 Aug 2025 10:36:36 +0000
Message-ID: <432489.patch.adf2fc259b5c@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/adf2fc259b5c326648546cfd9bbd61fe3b88450c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daltonlens/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/daltonlens/default.nix b/pkgs/development/python-modules/daltonlens/default.nix
index c27c69f3f8da..6a91288eef4c 100644
--- a/pkgs/development/python-modules/daltonlens/default.nix
+++ b/pkgs/development/python-modules/daltonlens/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  setuptools-git,
   numpy,
   pillow,
   pytestCheckHook,
@@ -18,9 +17,13 @@ buildPythonPackage rec {
     hash = "sha256-T7fXlRdFtcVw5WURPqZhCmulUi1ZnCfCXgcLtTHeNas=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail "setup_requires = setuptools_git" ""
+  '';
+
   build-system = [
     setuptools
-    setuptools-git
   ];
 
   dependencies = [
