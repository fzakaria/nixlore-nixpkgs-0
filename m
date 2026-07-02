From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311.pkgs.pip: fix eval
Date: Thu, 02 Jul 2026 22:27:32 +0000
Message-ID: <537965.patch.f961efa54345@nixpkgs.nixlore.dev>
In-Reply-To: <537965@nixpkgs.nixlore.dev>
References: <537965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537965/commits/f961efa543454e1b71efae733c4196d6558d6c3a
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sphinx bumped their minimum supported python from 3.11 to 3.12, but this
condition wasn't updated in the pip package accordingly.

Instead of just bumping here, let's reuse the sphinx.disabled condition
so that we don't need to worry about it in the future.
---
 pkgs/development/python-modules/pip/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 456baee0136e..405f18f475ab 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -29,6 +29,9 @@
 }:
 
 let
+
+  sphinxSupported = !sphinx.disabled;
+
   self = buildPythonPackage rec {
     pname = "pip";
     version = "25.3";
@@ -51,9 +54,8 @@ let
       flit-core
       installShellFiles
     ]
-    ++ lib.optionals (pythonAtLeast "3.11") [
+    ++ lib.optionals sphinxSupported [
       # docs
-      # (sphinx requires Python 3.11)
       sphinx
       sphinx-issues
     ];
@@ -61,13 +63,13 @@ let
     outputs = [
       "out"
     ]
-    ++ lib.optionals (pythonAtLeast "3.11") [
+    ++ lib.optionals sphinxSupported [
       "man"
     ];
 
     # pip uses a custom sphinx extension and unusual conf.py location, mimic the internal build rather than attempting
     # to fit sphinxHook see https://github.com/pypa/pip/blob/0778c1c153da7da457b56df55fb77cbba08dfb0c/noxfile.py#L129-L148
-    postBuild = lib.optionalString (pythonAtLeast "3.11") ''
+    postBuild = lib.optionalString sphinxSupported ''
       cd docs
 
       # remove references to sphinx extentions only required for html doc generation
