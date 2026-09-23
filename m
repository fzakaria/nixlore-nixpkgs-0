From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.django_5: skip flaky test
Date: Wed, 23 Sep 2026 07:03:25 +0000
Message-ID: <566094.patch.b3f4f11e7e41@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/b3f4f11e7e411e0a7b34c9216360b3410f8e1f39
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test checks performance and easily fails under cpu pressure.
---
 pkgs/development/python-modules/django/5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/django/5.nix b/pkgs/development/python-modules/django/5.nix
index d9ec648838c7..202233c29318 100644
--- a/pkgs/development/python-modules/django/5.nix
+++ b/pkgs/development/python-modules/django/5.nix
@@ -59,6 +59,7 @@ buildPythonPackage rec {
     ./5.2/pythonpath.patch
     # disable test that expects timezone issues
     ./5.2/disable-failing-test.patch
+    ./6.x/skip-flaky-tests.patch
   ]
   ++ lib.optionals withGdal [
     (replaceVars ./5.2/gdal.patch {
