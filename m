From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.django-formtools: disable failing test
Date: Thu, 04 Jun 2026 17:37:50 +0000
Message-ID: <528045.patch.a37b229b120e@nixpkgs.nixlore.dev>
In-Reply-To: <528045@nixpkgs.nixlore.dev>
References: <528045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528045/commits/a37b229b120ec965c464786c496f2a8ae94844ff
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8bfa3584308fe5579c14bba2e9e8335bff667b8)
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
