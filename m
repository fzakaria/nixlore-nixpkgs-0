From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: fix build, 2.4.3 -> 2.4.5
Date: Sat, 01 Aug 2026 23:51:34 +0000
Message-ID: <548263.patch.4e50f62e4d74@nixpkgs.nixlore.dev>
In-Reply-To: <548263@nixpkgs.nixlore.dev>
References: <548263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548263/commits/4e50f62e4d74bf8cb053b14957ef42f793e087b7
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdroidserver/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index db8439b21d1a..1251286670c0 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -9,7 +9,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fdroidserver";
-  version = "2.4.3";
+  version = "2.4.5";
 
   pyproject = true;
 
@@ -17,13 +17,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "fdroid";
     repo = "fdroidserver";
     tag = finalAttrs.version;
-    hash = "sha256-9gRMjqxYKB/OSu1vn3jtNy1hROCpm8yJptlhkTt2hZw=";
+    hash = "sha256-AiDhtYpaOXTRVY5QA7fOgfGbpCtdJYzt3tnY2lrGJao=";
   };
 
   pythonRelaxDeps = [
     "androguard"
     "pyasn1"
     "pyasn1-modules"
+    "ruamel-yaml"
+    "ruamel.yaml"
   ];
 
   pythonRemoveDeps = [
@@ -54,6 +56,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with python3Packages; [
+    asn1crypto
     androguard
     biplist
     clint
@@ -74,13 +77,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyyaml
     qrcode
     requests
-    (ruamel-yaml.overrideAttrs (old: {
-      src = fetchPypi {
-        pname = "ruamel.yaml";
-        version = "0.17.21";
-        hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
-      };
-    }))
+    ruamel-yaml
     sdkmanager
     yamllint
   ];
