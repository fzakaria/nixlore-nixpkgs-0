From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] weblate: don't auto-update core dependencies
Date: Fri, 10 Jul 2026 13:54:31 +0000
Message-ID: <540351.patch.d924fa9bd0f7@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351/commits/d924fa9bd0f79c113baf5d7da4a450aee3e43aa7
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/translate-toolkit/default.nix  | 2 ++
 pkgs/development/python-modules/translation-finder/default.nix | 2 ++
 pkgs/development/python-modules/weblate-fonts/default.nix      | 3 +++
 .../python-modules/weblate-language-data/default.nix           | 2 ++
 pkgs/development/python-modules/weblate-schemas/default.nix    | 2 ++
 5 files changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/translate-toolkit/default.nix b/pkgs/development/python-modules/translate-toolkit/default.nix
index de0e669b4cca..e7b5a3ce55a3 100644
--- a/pkgs/development/python-modules/translate-toolkit/default.nix
+++ b/pkgs/development/python-modules/translate-toolkit/default.nix
@@ -37,6 +37,8 @@ buildPythonPackage (finalAttrs: {
   version = "3.19.11";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # Only weblate uses this and we want to follow its version constraints
   src = fetchFromGitHub {
     owner = "translate";
     repo = "translate";
diff --git a/pkgs/development/python-modules/translation-finder/default.nix b/pkgs/development/python-modules/translation-finder/default.nix
index f7bf943da299..79ee3e701f85 100644
--- a/pkgs/development/python-modules/translation-finder/default.nix
+++ b/pkgs/development/python-modules/translation-finder/default.nix
@@ -15,6 +15,8 @@ buildPythonPackage (finalAttrs: {
 
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # Only weblate uses this and we want to follow its version constraints
   src = fetchFromGitHub {
     owner = "WeblateOrg";
     repo = "translation-finder";
diff --git a/pkgs/development/python-modules/weblate-fonts/default.nix b/pkgs/development/python-modules/weblate-fonts/default.nix
index f2285cde663e..e75d360f74bf 100644
--- a/pkgs/development/python-modules/weblate-fonts/default.nix
+++ b/pkgs/development/python-modules/weblate-fonts/default.nix
@@ -9,7 +9,10 @@ buildPythonPackage (finalAttrs: {
   pname = "weblate-fonts";
   version = "2026.1";
   pyproject = true;
+  __structuredAttrs = true;
 
+  # nixpkgs-update: no auto update
+  # Only weblate uses this and we want to follow its version constraints
   src = fetchFromGitHub {
     owner = "WeblateOrg";
     repo = "fonts";
diff --git a/pkgs/development/python-modules/weblate-language-data/default.nix b/pkgs/development/python-modules/weblate-language-data/default.nix
index 2b21cc849073..188f07bdef91 100644
--- a/pkgs/development/python-modules/weblate-language-data/default.nix
+++ b/pkgs/development/python-modules/weblate-language-data/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "2026.8";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # Only weblate uses this and we want to follow its version constraints
   src = fetchFromGitHub {
     owner = "WeblateOrg";
     repo = "language-data";
diff --git a/pkgs/development/python-modules/weblate-schemas/default.nix b/pkgs/development/python-modules/weblate-schemas/default.nix
index 5de6969fd76b..90f453231092 100644
--- a/pkgs/development/python-modules/weblate-schemas/default.nix
+++ b/pkgs/development/python-modules/weblate-schemas/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage (finalAttrs: {
 
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # Only weblate uses this and we want to follow its version constraints
   src = fetchFromGitHub {
     owner = "WeblateOrg";
     repo = "weblate_schemas";
