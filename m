From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/30] treewide: disable python bulk updater for monorepo projectfluent/python-fluent
Date: Fri, 18 Sep 2026 19:12:00 +0000
Message-ID: <564691.patch.d94538fd0932@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/d94538fd0932e96b459d2acd14d1d13e1674b68f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-fluent/fluent-pygments.nix         | 5 +++++
 .../python-modules/python-fluent/fluent-runtime.nix          | 5 +++++
 .../python-modules/python-fluent/fluent-syntax.nix           | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/python-fluent/fluent-pygments.nix b/pkgs/development/python-modules/python-fluent/fluent-pygments.nix
index 141e13c1d5c4..2cbfb931983d 100644
--- a/pkgs/development/python-modules/python-fluent/fluent-pygments.nix
+++ b/pkgs/development/python-modules/python-fluent/fluent-pygments.nix
@@ -41,6 +41,11 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "fluent.pygments" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     changelog = "https://github.com/projectfluent/python-fluent/blob/main/fluent.pygments/CHANGELOG.rst";
     description = "Plugin for pygments to add syntax highlighting of Fluent files in Sphinx";
diff --git a/pkgs/development/python-modules/python-fluent/fluent-runtime.nix b/pkgs/development/python-modules/python-fluent/fluent-runtime.nix
index 1a011956ecce..9819bb990d9a 100644
--- a/pkgs/development/python-modules/python-fluent/fluent-runtime.nix
+++ b/pkgs/development/python-modules/python-fluent/fluent-runtime.nix
@@ -50,6 +50,11 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "fluent.runtime" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     changelog = "https://github.com/projectfluent/python-fluent/blob/${src.rev}/fluent.runtime/CHANGELOG.rst";
     description = "Localization library for expressive translations";
diff --git a/pkgs/development/python-modules/python-fluent/fluent-syntax.nix b/pkgs/development/python-modules/python-fluent/fluent-syntax.nix
index ddaa43560f2a..3667b5ceca53 100644
--- a/pkgs/development/python-modules/python-fluent/fluent-syntax.nix
+++ b/pkgs/development/python-modules/python-fluent/fluent-syntax.nix
@@ -33,6 +33,11 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "fluent.syntax" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     changelog = "https://github.com/projectfluent/python-fluent/blob/${src.rev}/fluent.syntax/CHANGELOG.md";
     description = "Parse, analyze, process, and serialize Fluent files";
