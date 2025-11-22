From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aiormq: modernize
Date: Sat, 22 Nov 2025 15:16:43 +0000
Message-ID: <464019.patch.1767ae8132e3@nixpkgs.nixlore.dev>
In-Reply-To: <464019@nixpkgs.nixlore.dev>
References: <464019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464019/commits/1767ae8132e3f45b49906b343e910044537b179d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiormq/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiormq/default.nix b/pkgs/development/python-modules/aiormq/default.nix
index d0aad1b713d1..58ce082301dc 100644
--- a/pkgs/development/python-modules/aiormq/default.nix
+++ b/pkgs/development/python-modules/aiormq/default.nix
@@ -3,7 +3,6 @@
   aiomisc-pytest,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   pytestCheckHook,
   pamqp,
   yarl,
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "6.9.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aiormq";
@@ -24,13 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-ApwL3okhpc3Dtq4bfWCCnoikyRx+4zPI9XtJ+qPKQdg=";
   };
 
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
   pythonRelaxDeps = [ "pamqp" ];
 
-  propagatedBuildInputs = [
+  build-system = [ poetry-core ];
+
+  dependencies = [
     pamqp
     yarl
   ];
