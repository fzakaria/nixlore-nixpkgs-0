From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.asyncpg: use pytest_8_3
Date: Fri, 06 Feb 2026 16:13:37 +0000
Message-ID: <487673.patch.806c228695ab@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/806c228695ab50d42523add4a934f4566667a07b
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the tests fail with errors like

    execnet.gateway_base.DumpError: can't serialize <class 'decimal.Decimal'>
---
 pkgs/development/python-modules/asyncpg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
index 11c666f4126f..18ba323d79eb 100644
--- a/pkgs/development/python-modules/asyncpg/default.nix
+++ b/pkgs/development/python-modules/asyncpg/default.nix
@@ -9,7 +9,7 @@
   postgresql,
   pythonOlder,
   pytest-xdist,
-  pytestCheckHook,
+  pytest8_3CheckHook,
   setuptools,
   distro,
 }:
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     postgresql
     postgresql.pg_config
     pytest-xdist
-    pytestCheckHook
+    pytest8_3CheckHook
     distro
   ];
 
