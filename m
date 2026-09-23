From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.django-vtasks: 3.1.0 -> 3.2.0
Date: Wed, 23 Sep 2026 22:15:24 +0000
Message-ID: <566339.patch.61ca019b988d@nixpkgs.nixlore.dev>
In-Reply-To: <566339@nixpkgs.nixlore.dev>
References: <566339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566339/commits/61ca019b988dfbd2fe84f2f5f2abf073961a4da8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/glitchtip/django-vtasks/-/compare/v3.1.0...3.2.0

Changelog: https://gitlab.com/glitchtip/django-vtasks/-/releases/v3.2.0
---
 pkgs/development/python-modules/django-vtasks/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-vtasks/default.nix b/pkgs/development/python-modules/django-vtasks/default.nix
index 8fd95cd6ffd8..56c1edffa678 100644
--- a/pkgs/development/python-modules/django-vtasks/default.nix
+++ b/pkgs/development/python-modules/django-vtasks/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "django-vtasks";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "django-vtasks";
     tag = "v${version}";
-    hash = "sha256-Ny6dgW8XOpBsGi4wdxVGGFYH9ZQxtKKdRa0LHxlJMrU=";
+    hash = "sha256-nxQxInYp2GW3U3iY8sfUyLO2sK/hStKeMzyHhas8Euc=";
   };
 
   postPatch = ''
@@ -74,7 +74,8 @@ buildPythonPackage rec {
     pytest-django
     pytestCheckHook
     redisTestHook # contains valkey
-  ];
+  ]
+  ++ psycopg.optional-dependencies.pool;
 
   meta = {
     description = "Very fast valkey/postgres django tasks backend";
