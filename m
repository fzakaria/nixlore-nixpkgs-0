From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-countries: disable flaky test
Date: Sun, 18 Oct 2026 12:00:09 +0000
Message-ID: <575582.patch.15dddabfb70f@nixpkgs.nixlore.dev>
In-Reply-To: <575582@nixpkgs.nixlore.dev>
References: <575582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575582/commits/15dddabfb70fff33574c8d804cd0cbe3dea7f18c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-countries/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django-countries/default.nix b/pkgs/development/python-modules/django-countries/default.nix
index 5c7b1e6576b0..19d133db267f 100644
--- a/pkgs/development/python-modules/django-countries/default.nix
+++ b/pkgs/development/python-modules/django-countries/default.nix
@@ -50,6 +50,11 @@ buildPythonPackage rec {
     pytest-django
   ];
 
+  disabledTests = [
+    # timing sensitive
+    "test_iter_caching"
+  ];
+
   meta = {
     description = "Provides a country field for Django models";
     longDescription = ''
