From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.django-formset-js-improved: backport 0.5.0.4 changes
Date: Wed, 01 Oct 2025 01:25:11 +0000
Message-ID: <447623.patch.237fbfe6187e@nixpkgs.nixlore.dev>
In-Reply-To: <447623@nixpkgs.nixlore.dev>
References: <447623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447623/commits/237fbfe6187e92d4d011cc10d0ba7214a780a971
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release has not been pushed to Git, but the changese included in the
new release have.
---
 .../django-formset-js-improved/default.nix        | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-formset-js-improved/default.nix b/pkgs/development/python-modules/django-formset-js-improved/default.nix
index da8c2704b171..067a6faab9c5 100644
--- a/pkgs/development/python-modules/django-formset-js-improved/default.nix
+++ b/pkgs/development/python-modules/django-formset-js-improved/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
+  setuptools,
   django,
   django-jquery-js,
 }:
@@ -9,7 +11,7 @@
 buildPythonPackage rec {
   pname = "django-formset-js-improved";
   version = "0.5.0.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
@@ -18,9 +20,18 @@ buildPythonPackage rec {
     hash = "sha256-bOM24ldXk9WeV0jl6LIJB3BJ5hVWLA1PJTBBnJBoprU=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/pretix/django-formset-js/commit/7d8a33190d58ff9d75270264342eba82672d054e.patch";
+      hash = "sha256-eBRP0eqMnH7UM9cToR+diejO6dMDDVt2bbUHLDcaWjk=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
   buildInputs = [ django ];
 
-  propagatedBuildInputs = [ django-jquery-js ];
+  dependencies = [ django-jquery-js ];
 
   pythonImportsCheck = [ "djangoformsetjs" ];
 
