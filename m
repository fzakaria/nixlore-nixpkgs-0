From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/76] python3Packages.pyrate-limiter: 4.0.2 -> 4.1.0
Date: Mon, 30 Mar 2026 05:26:45 +0000
Message-ID: <504899.patch.fd1056f3de39@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/fd1056f3de39013e30a0d048ddbdad78c4c74f63
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vutran1710/PyrateLimiter/compare/v4.0.2...v4.1.0

Changelog: https://github.com/vutran1710/PyrateLimiter/blob/v4.1.0/CHANGELOG.md
---
 .../python-modules/pyrate-limiter/default.nix      | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyrate-limiter/default.nix b/pkgs/development/python-modules/pyrate-limiter/default.nix
index ebcfc85cdd5d..5de57d7bd3dc 100644
--- a/pkgs/development/python-modules/pyrate-limiter/default.nix
+++ b/pkgs/development/python-modules/pyrate-limiter/default.nix
@@ -22,21 +22,16 @@
 
 buildPythonPackage rec {
   pname = "pyrate-limiter";
-  version = "4.0.2";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vutran1710";
     repo = "PyrateLimiter";
     tag = "v${version}";
-    hash = "sha256-xWxe70J69g9Tq35GjdJeT7MjUdoSEGj8w1cIKvLxJss=";
+    hash = "sha256-2gWbabdRqwWiC4xbMx/VGBwwMcygVMKJswXgd4Ia+xE=";
   };
 
-  postPatch = ''
-    # tests cause too many connections to the postgres server and crash/timeout
-    sed -i "/create_postgres_bucket,/d" tests/conftest.py
-  '';
-
   build-system = [
     hatchling
     uv-dynamic-versioning
@@ -60,12 +55,13 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    filelock
     pytestCheckHook
     pytest-asyncio
     pytest-xdist
+    redis
     redisTestHook
-  ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ];
 
   disabledTestPaths = [
     # Slow: > 1.5 seconds/test run standalone on a fast machine
