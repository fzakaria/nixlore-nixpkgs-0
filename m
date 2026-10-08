From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goobook: 3.5.2 -> 3.5.3
Date: Thu, 08 Oct 2026 20:18:54 +0000
Message-ID: <571859.patch.435a135cc586@nixpkgs.nixlore.dev>
In-Reply-To: <571859@nixpkgs.nixlore.dev>
References: <571859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571859/commits/435a135cc586ff9ac42e28fb709029eb672d71e7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/goobook/goobook/-/compare/3.5.2...3.5.3

Fixes the build (simplejson pin) and the runtime, as 3.5.3 no longer uses
pkg_resources and moves from the deprecated oauth2client to google-auth.

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/go/goobook/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goobook/package.nix b/pkgs/by-name/go/goobook/package.nix
index 626a142b2e52..fa0922e96001 100644
--- a/pkgs/by-name/go/goobook/package.nix
+++ b/pkgs/by-name/go/goobook/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "goobook";
-  version = "3.5.2";
+  version = "3.5.3";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "goobook";
     repo = "goobook";
     tag = finalAttrs.version;
-    hash = "sha256-gWmeRlte+lP7VP9gbPuMHwhVkx91wQ0GpQFQRLJ29h8=";
+    hash = "sha256-hBO3HfRtSZ0cN+QnK33zVZlp2/Ws265ddCuZSPBOlYs=";
   };
 
   build-system = with python3Packages; [
@@ -29,14 +29,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "google-api-python-client"
+    "google-auth-httplib2"
     "pyxdg"
     "setuptools"
+    "simplejson"
   ];
 
   dependencies = with python3Packages; [
     google-api-python-client
+    google-auth
+    google-auth-httplib2
+    google-auth-oauthlib
     simplejson
-    oauth2client
     setuptools
     pyxdg
   ];
