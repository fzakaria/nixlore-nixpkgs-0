From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.anyio: 4.14.2 -> 4.15.1
Date: Thu, 01 Oct 2026 19:14:57 +0000
Message-ID: <569137.patch.6ac2b7169091@nixpkgs.nixlore.dev>
In-Reply-To: <569137@nixpkgs.nixlore.dev>
References: <569137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569137/commits/6ac2b7169091d128a127bcbdabe414cca56cdb60
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/agronholm/anyio/blob/4.15.1/docs/versionhistory.rst
(cherry picked from commit 20f328cd6386a6a1efb410c81fa764eb6d3d73d0)
---
 .../python-modules/anyio/default.nix           | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index 616b07091526..c7b180dfa819 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -3,7 +3,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  fetchpatch,
 
   # build-system
   setuptools-scm,
@@ -32,22 +32,27 @@
 
 buildPythonPackage rec {
   pname = "anyio";
-  version = "4.14.2";
+  version = "4.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "agronholm";
     repo = "anyio";
     tag = version;
-    hash = "sha256-MEU0c8/NI1vlyNtBsg/hGLv6DR619ZqoZzNY1eJLEWM=";
+    hash = "sha256-cuTOVLyqLfp4LMuBd1BnFgey2gu3wehDk7VAb7yoqng=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/agronholm/anyio/commit/818e4ac441fa27e9fac893496fc5a4fbe0a58689.patch";
+      hash = "sha256-BKREdk6kUQHxX8ab1dijdvNwBHNcCHK25cqal7lDbqA=";
+    })
+  ];
+
   build-system = [ setuptools-scm ];
 
   dependencies = [
     idna
-  ]
-  ++ lib.optionals (pythonOlder "3.13") [
     typing-extensions
   ];
 
@@ -106,6 +111,9 @@ buildPythonPackage rec {
 
     # fails to monkeypatch __file__.__main__
     "test_entrypoint_main_module"
+
+    # pip install requires network access
+    "test_sourceless_install"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # PermissionError: [Errno 1] Operation not permitted: '/dev/console'
