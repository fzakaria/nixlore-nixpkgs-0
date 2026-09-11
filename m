From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.frigidaire: modernize
Date: Fri, 11 Sep 2026 07:54:17 +0000
Message-ID: <562198.patch.728b2cb753c4@nixpkgs.nixlore.dev>
In-Reply-To: <562198@nixpkgs.nixlore.dev>
References: <562198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562198/commits/728b2cb753c47b0069e8b84e95f5abe045ec8d7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/frigidaire/default.nix          | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/frigidaire/default.nix b/pkgs/development/python-modules/frigidaire/default.nix
index c78de2a0f929..eae8d83a0790 100644
--- a/pkgs/development/python-modules/frigidaire/default.nix
+++ b/pkgs/development/python-modules/frigidaire/default.nix
@@ -1,15 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  certifi,
-  chardet,
   fetchFromGitHub,
-  idna,
   pytestCheckHook,
   requests,
   responses,
   setuptools,
-  urllib3,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -29,15 +25,9 @@ buildPythonPackage (finalAttrs: {
       --replace-fail 'version = "0.0.0-dev"' 'version = "${finalAttrs.version}"'
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
-    certifi
-    chardet
-    idna
-    requests
-    urllib3
-  ];
+  dependencies = [ requests ];
 
   nativeCheckInputs = [
     pytestCheckHook
