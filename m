From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lasuite-docs: 3.4.2 -> 3.6.0
Date: Sat, 13 Sep 2025 21:55:48 +0000
Message-ID: <442744.patch.9beed5436762@nixpkgs.nixlore.dev>
In-Reply-To: <442744@nixpkgs.nixlore.dev>
References: <442744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442744/commits/9beed5436762949c19763b32cd23600eb85f934d
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../la/lasuite-docs/mjml-mail-dir.patch       | 26 -------------------
 pkgs/by-name/la/lasuite-docs/package.nix      |  9 +++----
 2 files changed, 3 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/la/lasuite-docs/mjml-mail-dir.patch

diff --git a/pkgs/by-name/la/lasuite-docs/mjml-mail-dir.patch b/pkgs/by-name/la/lasuite-docs/mjml-mail-dir.patch
deleted file mode 100644
index 4d9f554648c8..000000000000
--- a/pkgs/by-name/la/lasuite-docs/mjml-mail-dir.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/mail/bin/html-to-plain-text b/src/mail/bin/html-to-plain-text
-index ced0c13d..bcdef288 100755
---- a/src/mail/bin/html-to-plain-text
-+++ b/src/mail/bin/html-to-plain-text
-@@ -1,7 +1,7 @@
- #!/usr/bin/env bash
- set -eo pipefail
- # Run html-to-text to convert all html files to text files
--DIR_MAILS="../backend/core/templates/mail/"
-+DIR_MAILS="${DIR_MAILS:-../backend/core/templates/mail}/"
- 
- if [ ! -d "${DIR_MAILS}" ]; then
-   mkdir -p "${DIR_MAILS}";
-diff --git a/src/mail/bin/mjml-to-html b/src/mail/bin/mjml-to-html
-index fb5710b0..15e2fc7d 100755
---- a/src/mail/bin/mjml-to-html
-+++ b/src/mail/bin/mjml-to-html
-@@ -1,7 +1,7 @@
- #!/usr/bin/env bash
- 
- # Run mjml command to convert all mjml templates to html files
--DIR_MAILS="../backend/core/templates/mail/html/"
-+DIR_MAILS="${DIR_MAILS:-../backend/core/templates/mail}/html/"
- 
- if [ ! -d "${DIR_MAILS}" ]; then
-   mkdir -p "${DIR_MAILS}";
diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index 322f61ae8e95..9268b4fc5969 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -26,12 +26,12 @@ let
     };
   };
 
-  version = "3.4.2";
+  version = "3.6.0";
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-uo49y+tJXdc8gfFIHSIEk0DEowMsHWA64IxlHpFHUTU=";
+    hash = "sha256-8bD+rBEN0GEQz3tiPEQYmf/mpijPefFmQchGhYkVBVY=";
   };
 
   mail-templates = stdenv.mkDerivation {
@@ -40,10 +40,7 @@ let
 
     sourceRoot = "source/src/mail";
 
-    patches = [ ./mjml-mail-dir.patch ];
-    patchFlags = [ "-p3" ];
-
-    env.DIR_MAILS = "${placeholder "out"}";
+    env.DOCS_DIR_MAILS = "${placeholder "out"}";
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/src/mail/yarn.lock";
