From: "1000101" <euai@euoi.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/87] netbox: 4.7.3 -> 4.7.6
Date: Tue, 01 Dec 2026 15:28:38 +0000
Message-ID: <596149.patch.18539c7970d2@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/18539c7970d26d85897eab6d4fc1091cc35dad13
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/package.nix                 | 7 +++++--
 pkgs/by-name/ne/netbox/test-netbox-requirements.py | 4 +++-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/package.nix b/pkgs/by-name/ne/netbox/package.nix
index c9c811c6ab7b..45b0a7015128 100644
--- a/pkgs/by-name/ne/netbox/package.nix
+++ b/pkgs/by-name/ne/netbox/package.nix
@@ -7,6 +7,7 @@
   nix-update-script,
   runCommand,
   writers,
+  zensical,
 }:
 let
   py = python3.override {
@@ -18,14 +19,14 @@ let
 in
 py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "netbox";
-  version = "4.7.3";
+  version = "4.7.6";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t/Ch4BNLrO3YhZo7BCY2xy3ArHrHh3qsH5d0o3SvRBc=";
+    hash = "sha256-xF+msh9hiHNw0wgWd523nJrUbUZSdfn/4HfJFhpwe+M=";
   };
 
   patches = [
@@ -46,6 +47,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
         django-pgware
         django-prometheus
         django-redis
+        django-rich
         django-rq
         django-storages
         django-tables2
@@ -91,6 +93,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     mkdocs-material-extensions
     mkdocstrings
     mkdocstrings-python
+    zensical
   ];
 
   postBuild = ''
diff --git a/pkgs/by-name/ne/netbox/test-netbox-requirements.py b/pkgs/by-name/ne/netbox/test-netbox-requirements.py
index c4b7e92cb883..4e44e0c24e54 100644
--- a/pkgs/by-name/ne/netbox/test-netbox-requirements.py
+++ b/pkgs/by-name/ne/netbox/test-netbox-requirements.py
@@ -66,7 +66,9 @@ def get_requirements(base_requirements: Path) -> list[Requirement]:
         if requirement.strip() != ""
         and not requirement.startswith("#")
         # Documentation building
-        and not requirement.startswith(("mkdocs", "zensical"))
+        and not requirement.startswith(
+            ("mkdocs", "zensical", "pymdown-extensions")
+        )
     ]
 
 
