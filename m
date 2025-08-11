From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs: fix mail notifications
Date: Mon, 11 Aug 2025 09:10:53 +0000
Message-ID: <432753.patch.5597a4f8f9f8@nixpkgs.nixlore.dev>
In-Reply-To: <432753@nixpkgs.nixlore.dev>
References: <432753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432753/commits/5597a4f8f9f82e6a4829f3527728016c07838f4f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build-process doesn't install the mjml-based mail templates which
results in the following log-lines when trying to invite somebody by
email to collaborate on a document:

    Aug 11 08:25:08 lasuite gunicorn[345]:   File "/nix/store/4h2z6psmq0nizy39psyf2lil0cqiwl42-python3.13-django-5.2.4/lib/python3.13/site-packages/django/template/loader.py", line 19, in get_template
    Aug 11 08:25:08 lasuite gunicorn[345]:     raise TemplateDoesNotExist(template_name, chain=chain)
    Aug 11 08:25:08 lasuite gunicorn[345]: django.template.exceptions.TemplateDoesNotExist: mail/html/template.html
---
 .../la/lasuite-docs/mjml-mail-dir.patch       | 26 +++++++++++
 pkgs/by-name/la/lasuite-docs/package.nix      | 44 ++++++++++++++++---
 2 files changed, 65 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/la/lasuite-docs/mjml-mail-dir.patch

diff --git a/pkgs/by-name/la/lasuite-docs/mjml-mail-dir.patch b/pkgs/by-name/la/lasuite-docs/mjml-mail-dir.patch
new file mode 100644
index 000000000000..4d9f554648c8
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-docs/mjml-mail-dir.patch
@@ -0,0 +1,26 @@
+diff --git a/src/mail/bin/html-to-plain-text b/src/mail/bin/html-to-plain-text
+index ced0c13d..bcdef288 100755
+--- a/src/mail/bin/html-to-plain-text
++++ b/src/mail/bin/html-to-plain-text
+@@ -1,7 +1,7 @@
+ #!/usr/bin/env bash
+ set -eo pipefail
+ # Run html-to-text to convert all html files to text files
+-DIR_MAILS="../backend/core/templates/mail/"
++DIR_MAILS="${DIR_MAILS:-../backend/core/templates/mail}/"
+ 
+ if [ ! -d "${DIR_MAILS}" ]; then
+   mkdir -p "${DIR_MAILS}";
+diff --git a/src/mail/bin/mjml-to-html b/src/mail/bin/mjml-to-html
+index fb5710b0..15e2fc7d 100755
+--- a/src/mail/bin/mjml-to-html
++++ b/src/mail/bin/mjml-to-html
+@@ -1,7 +1,7 @@
+ #!/usr/bin/env bash
+ 
+ # Run mjml command to convert all mjml templates to html files
+-DIR_MAILS="../backend/core/templates/mail/html/"
++DIR_MAILS="${DIR_MAILS:-../backend/core/templates/mail}/html/"
+ 
+ if [ ! -d "${DIR_MAILS}" ]; then
+   mkdir -p "${DIR_MAILS}";
diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index f25376f6080e..322f61ae8e95 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -1,9 +1,14 @@
 {
+  stdenv,
   lib,
   python3,
   fetchFromGitHub,
   nixosTests,
   fetchPypi,
+  fetchYarnDeps,
+  nodejs,
+  yarnBuildHook,
+  yarnConfigHook,
 }:
 let
   python = python3.override {
@@ -20,13 +25,8 @@ let
       };
     };
   };
-in
 
-python.pkgs.buildPythonApplication rec {
-  pname = "lasuite-docs";
   version = "3.4.2";
-  pyproject = true;
-
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
@@ -34,6 +34,37 @@ python.pkgs.buildPythonApplication rec {
     hash = "sha256-uo49y+tJXdc8gfFIHSIEk0DEowMsHWA64IxlHpFHUTU=";
   };
 
+  mail-templates = stdenv.mkDerivation {
+    name = "lasuite-docs-${version}-mjml";
+    inherit src;
+
+    sourceRoot = "source/src/mail";
+
+    patches = [ ./mjml-mail-dir.patch ];
+    patchFlags = [ "-p3" ];
+
+    env.DIR_MAILS = "${placeholder "out"}";
+
+    offlineCache = fetchYarnDeps {
+      yarnLock = "${src}/src/mail/yarn.lock";
+      hash = "sha256-oyLs7Df+KGzqCW8uF/7uzcL6ecMx8kHMzpuHSSywwfw=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      yarnConfigHook
+      yarnBuildHook
+    ];
+
+    dontInstall = true;
+  };
+in
+
+python.pkgs.buildPythonApplication rec {
+  pname = "lasuite-docs";
+  pyproject = true;
+  inherit version src;
+
   sourceRoot = "source/src/backend";
 
   patches = [
@@ -108,6 +139,9 @@ python.pkgs.buildPythonApplication rec {
         --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
       makeWrapper ${lib.getExe python.pkgs.gunicorn} $out/bin/gunicorn \
         --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
+
+      mkdir -p $out/${python.sitePackages}/core/templates
+      ln -sv ${mail-templates}/ $out/${python.sitePackages}/core/templates/mail
     '';
 
   passthru.tests = {
