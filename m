From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.mkdocs-gitlab: modernize
Date: Fri, 10 Oct 2025 07:43:37 +0000
Message-ID: <450593.patch.7ffa8dc33e02@nixpkgs.nixlore.dev>
In-Reply-To: <450593@nixpkgs.nixlore.dev>
References: <450593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450593/commits/7ffa8dc33e0209308d92e39e298ed06aab57477f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-gitlab-plugin/default.nix          | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-gitlab-plugin/default.nix b/pkgs/development/python-modules/mkdocs-gitlab-plugin/default.nix
index 39d0bd890e93..b5c9c683e78f 100644
--- a/pkgs/development/python-modules/mkdocs-gitlab-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-gitlab-plugin/default.nix
@@ -1,17 +1,15 @@
 {
+  lib,
   buildPythonPackage,
   fetchzip,
-  isPy3k,
-  lib,
   mkdocs,
+  setuptools,
 }:
 
 buildPythonPackage {
   pname = "mkdocs-gitlab-plugin";
   version = "0.1.4";
-  format = "setuptools";
-
-  disabled = !isPy3k;
+  pyproject = true;
 
   src = fetchzip {
     url = "https://gitlab.inria.fr/vidjil/mkdocs-gitlab-plugin/-/archive/fb87fbfd404839e661a799c540664b1103096a5f/mkdocs-gitlab-plugin-fb87fbfd404839e661a799c540664b1103096a5f.tar.gz";
@@ -20,20 +18,24 @@ buildPythonPackage {
 
   patches = [ ./mkdocs-gitlab-plugin.diff ];
 
-  propagatedBuildInputs = [ mkdocs ];
+  build-system = [ setuptools ];
+
+  dependencies = [ mkdocs ];
+
+  # Module has no tests
+  doCheck = false;
 
   pythonImportsCheck = [ "mkdocs_gitlab_plugin" ];
 
   meta = with lib; {
-    description = "MkDocs plugin to transform strings such as #1234, %56, or !789 into links to a Gitlab repository";
-    homepage = "https://gitlab.inria.fr/vidjil/mkdocs-gitlab-plugin";
-    license = licenses.mit;
-    maintainers = with maintainers; [ snpschaaf ];
+    description = "MkDocs plugin to transform strings into links to a Gitlab repository";
     longDescription = ''
-      Plugin for MkDocs.
       Transform handles such as #1234, %56, !789, &12 or $34 into links to a gitlab repository,
       given by the gitlab_url configuration option.
       Before the #/%/!/&/$ is needed either a space, a '(', or a '['.
     '';
+    homepage = "https://gitlab.inria.fr/vidjil/mkdocs-gitlab-plugin";
+    license = licenses.mit;
+    maintainers = with maintainers; [ snpschaaf ];
   };
 }
