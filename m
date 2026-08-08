From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] python3Packages.django-formtools: disable failing test
Date: Sat, 08 Aug 2026 22:40:07 +0000
Message-ID: <550626.patch.f94549214574@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626/commits/f94549214574b870186113d09389a6de8ddbb4f7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-formtools/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-formtools/default.nix b/pkgs/development/python-modules/django-formtools/default.nix
index a5e1c9ad8304..653ec7e7fc6e 100644
--- a/pkgs/development/python-modules/django-formtools/default.nix
+++ b/pkgs/development/python-modules/django-formtools/default.nix
@@ -40,9 +40,10 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # mismatch between test collection of django and pytest-django
     "TestStorage"
-    # Django 6.0.6/5.2.15 compat issue
-    # https://github.com/jazzband/django-formtools/issues/298
-    "test_reset_cookie"
+  ]
+  ++ lib.optionals (lib.versionAtLeast django.version "6.1") [
+    # https://github.com/jazzband/django-formtools/issues/303
+    "test_manipulated_cookie"
   ];
 
   pythonImportsCheck = [ "formtools" ];
