From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.vilfo-api-client: migrate to pyproject
Date: Mon, 25 May 2026 19:57:23 +0000
Message-ID: <524168.patch.4574fd47dc31@nixpkgs.nixlore.dev>
In-Reply-To: <524168@nixpkgs.nixlore.dev>
References: <524168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524168/commits/4574fd47dc317fa41dbf45891bf614d210c4183b
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vilfo-api-client/default.nix      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/vilfo-api-client/default.nix b/pkgs/development/python-modules/vilfo-api-client/default.nix
index e0cda56a9349..3ae3bde09573 100644
--- a/pkgs/development/python-modules/vilfo-api-client/default.nix
+++ b/pkgs/development/python-modules/vilfo-api-client/default.nix
@@ -8,12 +8,13 @@
   semver,
   pytestCheckHook,
   responses,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "vilfo-api-client";
   version = "0.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ManneW";
@@ -22,14 +23,17 @@ buildPythonPackage rec {
     hash = "sha256-ZlmriBd+M+54ux/UNYa355mkz808/NxSz7IzmWouA0c=";
   };
 
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
   postPatch = ''
     substituteInPlace setup.cfg \
       --replace "get-mac" "getmac"
   '';
 
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     getmac
     requests
     semver
