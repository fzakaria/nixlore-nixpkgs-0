From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] python3Packages.virtualenv-clone: migrate to pyproject
Date: Mon, 25 May 2026 15:41:45 +0000
Message-ID: <524064.patch.9ace719aeaa6@nixpkgs.nixlore.dev>
In-Reply-To: <524064@nixpkgs.nixlore.dev>
References: <524064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524064/commits/9ace719aeaa6b65430d0ccf740f8d7e98b3d5f00
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/virtualenv-clone/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv-clone/default.nix b/pkgs/development/python-modules/virtualenv-clone/default.nix
index cceee784a234..3333a15c6dfc 100644
--- a/pkgs/development/python-modules/virtualenv-clone/default.nix
+++ b/pkgs/development/python-modules/virtualenv-clone/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   virtualenv,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "virtualenv-clone";
   version = "0.5.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "edwardgeorge";
@@ -18,6 +19,8 @@ buildPythonPackage rec {
     hash = "sha256-qrN74IwLRqiVPxU8gVhdiM34yBmiS/5ot07uroYPDVw=";
   };
 
+  build-system = [ setuptools ];
+
   postPatch = ''
     substituteInPlace tests/__init__.py \
       --replace-fail "'virtualenv'" "'${virtualenv}/bin/virtualenv'" \
@@ -35,7 +38,7 @@ buildPythonPackage rec {
         "pth = '$(mktemp -d)/test_fixup_pth_file.pth'"
   '';
 
-  propagatedBuildInputs = [ virtualenv ];
+  dependencies = [ virtualenv ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
