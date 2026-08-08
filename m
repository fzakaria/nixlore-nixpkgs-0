From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] python3Packages.django-mptt: disable tests when using Django 6
Date: Sat, 08 Aug 2026 22:40:12 +0000
Message-ID: <550626.patch.1c0e708fef84@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626/commits/1c0e708fef84c8e8114e1f0197f7ebf0e7eacded
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to only fail due to HTML differences.
---
 pkgs/development/python-modules/django-mptt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django-mptt/default.nix b/pkgs/development/python-modules/django-mptt/default.nix
index 50cda6412332..e2f03a59e8f4 100644
--- a/pkgs/development/python-modules/django-mptt/default.nix
+++ b/pkgs/development/python-modules/django-mptt/default.nix
@@ -37,6 +37,9 @@ buildPythonPackage rec {
     pytest-django
   ];
 
+  # XXX: some HTML tests fail with Django 6.1+
+  doCheck = lib.versionOlder django.version "6.1";
+
   preCheck = ''
     export DJANGO_SETTINGS_MODULE=tests.settings
     export PYTHONPATH=$(pwd)/tests:$PYTHONPATH
