From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.philipstv: modernize
Date: Sat, 08 Nov 2025 01:31:30 +0000
Message-ID: <459629.patch.af0f9f884d1b@nixpkgs.nixlore.dev>
In-Reply-To: <459629@nixpkgs.nixlore.dev>
References: <459629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459629/commits/af0f9f884d1b59e9b1fd0dc8834022efc3ae4d65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/philipstv/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/philipstv/default.nix b/pkgs/development/python-modules/philipstv/default.nix
index 5f0231d9e695..82ecfccb3130 100644
--- a/pkgs/development/python-modules/philipstv/default.nix
+++ b/pkgs/development/python-modules/philipstv/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  pythonOlder,
   poetry-core,
   poetry-dynamic-versioning,
   installShellFiles,
@@ -21,8 +20,6 @@ buildPythonPackage rec {
   version = "3.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "bcyran";
     repo = "philipstv";
@@ -65,7 +62,7 @@ buildPythonPackage rec {
   meta = {
     description = "CLI and library to control Philips Android-powered TVs";
     homepage = "https://github.com/bcyran/philipstv";
-    changelog = "https://github.com/bcyran/philipstv/releases/tag/${version}";
+    changelog = "https://github.com/bcyran/philipstv/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     mainProgram = "philipstv";
     maintainers = with lib.maintainers; [ bcyran ];
