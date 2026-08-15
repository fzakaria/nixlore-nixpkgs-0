From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tldextract: 5.3.1 -> 5.3.2
Date: Sat, 15 Aug 2026 10:35:56 +0000
Message-ID: <552943.patch.aaf93fd22258@nixpkgs.nixlore.dev>
In-Reply-To: <552943@nixpkgs.nixlore.dev>
References: <552943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552943/commits/aaf93fd22258551d16e203d0c036aa3be8a0042d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/john-kurkowski/tldextract/blob/5.3.2/CHANGELOG.md
---
 pkgs/development/python-modules/tldextract/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tldextract/default.nix b/pkgs/development/python-modules/tldextract/default.nix
index 6f89bbe7a957..3061b199e7c6 100644
--- a/pkgs/development/python-modules/tldextract/default.nix
+++ b/pkgs/development/python-modules/tldextract/default.nix
@@ -11,27 +11,28 @@
   responses,
   setuptools,
   setuptools-scm,
+  sybil,
   syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "tldextract";
-  version = "5.3.1";
+  version = "5.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "john-kurkowski";
     repo = "tldextract";
     tag = finalAttrs.version;
-    hash = "sha256-WPf996EVVEKxD+ZFDB8nIrrd1Sxr+IOI8I19J+KMPRg=";
+    hash = "sha256-n5lwh1A57gpdTRpXx3TJ9qZwEEHGSb3Nm7U3TOPDsk4=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     filelock
     idna
     requests
@@ -42,6 +43,7 @@ buildPythonPackage (finalAttrs: {
     pytest-mock
     pytestCheckHook
     responses
+    sybil
     syrupy
   ];
 
