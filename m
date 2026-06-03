From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.django-formtools: disable failing test
Date: Wed, 03 Jun 2026 23:07:53 +0000
Message-ID: <527775.patch.d8bfa3584308@nixpkgs.nixlore.dev>
In-Reply-To: <527775@nixpkgs.nixlore.dev>
References: <527775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527775/commits/d8bfa3584308fe5579c14bba2e9e8335bff667b8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-formtools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django-formtools/default.nix b/pkgs/development/python-modules/django-formtools/default.nix
index 3b38956a7fd6..c4b1afd38033 100644
--- a/pkgs/development/python-modules/django-formtools/default.nix
+++ b/pkgs/development/python-modules/django-formtools/default.nix
@@ -40,6 +40,9 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # mismatch between test collection of django and pytest-django
     "TestStorage"
+    # Django 6.0.6/5.2.15 compat issue
+    # https://github.com/jazzband/django-formtools/issues/298
+    "test_reset_cookie"
   ];
 
   pythonImportsCheck = [ "formtools" ];
