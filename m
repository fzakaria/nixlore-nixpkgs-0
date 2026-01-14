From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] python3Packages.fipy: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:43 +0000
Message-ID: <479981.patch.cba6d47ca256@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/cba6d47ca2563a17c56839b69a0355a4e6ef6d86
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fipy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fipy/default.nix b/pkgs/development/python-modules/fipy/default.nix
index c2dcdd60488d..40d8434a88d3 100644
--- a/pkgs/development/python-modules/fipy/default.nix
+++ b/pkgs/development/python-modules/fipy/default.nix
@@ -15,7 +15,6 @@
   openssh,
   fetchFromGitHub,
   pythonAtLeast,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -26,7 +25,7 @@ buildPythonPackage rec {
   # Python 3.12 is not yet supported.
   # https://github.com/usnistgov/fipy/issues/997
   # https://github.com/usnistgov/fipy/pull/1023
-  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
+  disabled = pythonAtLeast "3.12";
 
   src = fetchFromGitHub {
     owner = "usnistgov";
