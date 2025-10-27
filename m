From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.mdformat-mkdocs: modernize
Date: Mon, 27 Oct 2025 04:36:58 +0000
Message-ID: <456082.patch.0f317c1a1af6@nixpkgs.nixlore.dev>
In-Reply-To: <456082@nixpkgs.nixlore.dev>
References: <456082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456082/commits/0f317c1a1af62edba89838abc9ccd9b48a6a3df1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed pythonOlder restriction and updated build inputs.
---
 .../development/python-modules/mdformat-mkdocs/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-mkdocs/default.nix b/pkgs/development/python-modules/mdformat-mkdocs/default.nix
index 98377cb5164b..73c91c380429 100644
--- a/pkgs/development/python-modules/mdformat-mkdocs/default.nix
+++ b/pkgs/development/python-modules/mdformat-mkdocs/default.nix
@@ -14,7 +14,6 @@
   more-itertools,
   pytest-snapshot,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "4.4.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "KyleKing";
     repo = "mdformat-mkdocs";
@@ -31,9 +28,9 @@ buildPythonPackage rec {
     hash = "sha256-u3IHqllknX6ilReXRVyZoDfqid8Ioe+zvC3wPh04HXo=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     mdformat
     mdformat-gfm
     mdit-py-plugins
