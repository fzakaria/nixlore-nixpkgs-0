From: "E26D48B308C7C1C39CD3C3E686B35D9789EBE4A5" <thetoddluci0@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdfkit: remove
Date: Sat, 28 Nov 2026 06:58:06 +0000
Message-ID: <594462.patch.704fa45e86f8@nixpkgs.nixlore.dev>
In-Reply-To: <594462@nixpkgs.nixlore.dev>
References: <594462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594462/commits/704fa45e86f89d36bc18513526ebca6e0b8f371b
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pdfkit has been deprecated since 2023, it's last release
was in 2021, and it has known vulnerabilities.

https://github.com/JazzCore/python-pdfkit/commit/9962afa17c958869a8d33144044703d1746cf588

Fixes CVE-2025-26240
---
 pkgs/by-name/de/dep-scan/package.nix          |  1 -
 pkgs/by-name/mo/mobsf/package.nix             |  2 --
 .../python-modules/pdfkit/default.nix         | 25 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 5 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pdfkit/default.nix

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 96168dee73f7..81512ad4db9f 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -41,7 +41,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     jinja2
     oras
     packageurl-python
-    pdfkit
     pygithub
     pyyaml
     quart
diff --git a/pkgs/by-name/mo/mobsf/package.nix b/pkgs/by-name/mo/mobsf/package.nix
index a0d892a33fb5..9adc87250ee6 100644
--- a/pkgs/by-name/mo/mobsf/package.nix
+++ b/pkgs/by-name/mo/mobsf/package.nix
@@ -25,7 +25,6 @@ let
     shelljob
     asn1crypto
     distro
-    pdfkit
     google-play-scraper
     frida-python
     tldextract
@@ -98,7 +97,6 @@ buildPythonApplication (finalAttrs: {
     shelljob
     asn1crypto
     distro
-    pdfkit
     google-play-scraper
     frida-python
     tldextract
diff --git a/pkgs/development/python-modules/pdfkit/default.nix b/pkgs/development/python-modules/pdfkit/default.nix
deleted file mode 100644
index 4e048bd18c6f..000000000000
--- a/pkgs/development/python-modules/pdfkit/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "pdfkit";
-  version = "1.0.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-mS+CHh4Y/IoOcB7K4ktRotWYKWoYDK7gokwK8YHaAqk=";
-  };
-
-  # tests are not distributed
-  doCheck = false;
-
-  meta = {
-    homepage = "https://pypi.org/project/pdfkit/";
-    description = "Wkhtmltopdf python wrapper to convert html to pdf using the webkit rendering engine and qt";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 977e6b4ba1b1..42f399f97351 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -536,6 +536,7 @@ mapAliases {
   pbar = pbar2; # added 2026-10-08
   pcbnew-transition = throw "'pcbnew-transition' has been renamed to/replaced by 'pcbnewtransition'"; # Converted to throw 2025-10-29
   pcbnewtransition = throw "'pcbnewtransition' has been removed as it is unmaintained and incompatible with KiCad 10+"; # Added 2026-08-30
+  pdfkit = throw "'pdfkit' has been removed as it has been deprecated since 2023 and has known vulnerabilities"; # Added 11-27-2026
   pdfminer = throw "'pdfminer' has been renamed to/replaced by 'pdfminer-six'"; # Converted to throw 2025-10-29
   peakrdl = throw "'peakrdl' has been renamed to/replaced by 'peakrdl-cli'"; # added 2026-07-14
   pep257 = throw "'pep257' has been renamed to/replaced by 'pydocstyle'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8fbd30ad1504..9b87d33f619c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13617,8 +13617,6 @@ self: super: with self; {
 
   pdf2image = callPackage ../development/python-modules/pdf2image { };
 
-  pdfkit = callPackage ../development/python-modules/pdfkit { };
-
   pdfminer-six = callPackage ../development/python-modules/pdfminer-six { };
 
   pdfplumber = callPackage ../development/python-modules/pdfplumber { };
