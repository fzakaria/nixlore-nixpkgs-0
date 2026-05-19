From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python314Packages.django-vtasks: 1.0.3 -> 2.1.1
Date: Tue, 19 May 2026 21:03:03 +0000
Message-ID: <522067.patch.f8c8dab2aea1@nixpkgs.nixlore.dev>
In-Reply-To: <522067@nixpkgs.nixlore.dev>
References: <522067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522067/commits/f8c8dab2aea1d93277ed0f43a1613879e4622bb4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/glitchtip/django-vtasks/-/compare/v1.0.3...v2.1.1
---
 .../python-modules/django-vtasks/default.nix       | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-vtasks/default.nix b/pkgs/development/python-modules/django-vtasks/default.nix
index ca0c1ec7e30e..d890b5894ef3 100644
--- a/pkgs/development/python-modules/django-vtasks/default.nix
+++ b/pkgs/development/python-modules/django-vtasks/default.nix
@@ -4,6 +4,7 @@
   croniter,
   dj-database-url,
   django-valkey,
+  django-vcache,
   django,
   fetchFromGitLab,
   hatchling,
@@ -16,21 +17,20 @@
   pytest-django,
   pytestCheckHook,
   pythonOlder,
+  pyzstd,
   redisTestHook,
-  valkey,
-  zstandard,
 }:
 
 buildPythonPackage rec {
   pname = "django-vtasks";
-  version = "1.0.3";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "django-vtasks";
     tag = "v${version}";
-    hash = "sha256-75W63HsLBT4EPQCiAXjd9qr6n07/2e5GCUNWeDzXUq0=";
+    hash = "sha256-f9x6atPMYgQQ/jpCJdDj33l+mhyei+6IWi4bqqVWxU8=";
   };
 
   postPatch = ''
@@ -47,12 +47,11 @@ buildPythonPackage rec {
     django
     orjson
     croniter
-  ]
-  ++ lib.optional (pythonOlder "3.14") zstandard;
+  ];
 
   optional-dependencies = {
     metrics = [ prometheus-client ];
-    valkey = [ valkey ] ++ valkey.optional-dependencies.libvalkey;
+    valkey = [ django-vcache ] ++ lib.optional (pythonOlder "3.14") pyzstd;
   };
 
   pythonImportsCheck = [ "django_vtasks" ];
@@ -67,6 +66,7 @@ buildPythonPackage rec {
 
     dj-database-url
     django-valkey
+    django-vcache
     postgresql
     postgresqlTestHook
     psycopg
