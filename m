From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-lasuite: test lasuite-docs/meet in passthru
Date: Wed, 19 Nov 2025 01:31:20 +0000
Message-ID: <463058.patch.1295484adcc5@nixpkgs.nixlore.dev>
In-Reply-To: <463058@nixpkgs.nixlore.dev>
References: <463058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463058/commits/1295484adcc5b19668b340ff915b40a6b6cb8bef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-lasuite/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/django-lasuite/default.nix b/pkgs/development/python-modules/django-lasuite/default.nix
index cf87655c404f..753eceb4ce50 100644
--- a/pkgs/development/python-modules/django-lasuite/default.nix
+++ b/pkgs/development/python-modules/django-lasuite/default.nix
@@ -16,6 +16,7 @@
   responses,
   celery,
   pytestCheckHook,
+  nixosTests,
 }:
 
 buildPythonPackage rec {
@@ -60,6 +61,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "lasuite" ];
 
+  passthru.tests = {
+    inherit (nixosTests)
+      lasuite-docs
+      lasuite-meet
+      ;
+  };
+
   meta = {
     description = "Common library for La Suite Django projects and Proconnected Django projects";
     homepage = "https://github.com/suitenumerique/django-lasuite";
