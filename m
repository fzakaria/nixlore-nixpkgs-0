From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.django-haystack: mark broken
Date: Mon, 11 May 2026 19:59:31 +0000
Message-ID: <519139.patch.6db9dd742871@nixpkgs.nixlore.dev>
In-Reply-To: <519139@nixpkgs.nixlore.dev>
References: <519139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519139/commits/6db9dd7428715630d619e1487af174424facf89c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crashes in ForkServer and the tests never complete.
---
 pkgs/development/python-modules/django-haystack/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django-haystack/default.nix b/pkgs/development/python-modules/django-haystack/default.nix
index ad954d9cd54c..847843fd21e4 100644
--- a/pkgs/development/python-modules/django-haystack/default.nix
+++ b/pkgs/development/python-modules/django-haystack/default.nix
@@ -7,6 +7,7 @@
   geopy,
   packaging,
   pysolr,
+  pythonAtLeast,
   python-dateutil,
   requests,
   setuptools-scm,
@@ -58,6 +59,8 @@ buildPythonPackage rec {
   '';
 
   meta = {
+    # crashes in threading during tests
+    broken = pythonAtLeast "3.14";
     description = "Pluggable search for Django";
     homepage = "http://haystacksearch.org/";
     changelog = "https://github.com/django-haystack/django-haystack/releases/tag/v${version}";
