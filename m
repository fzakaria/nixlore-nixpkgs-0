From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] python3Packages.asynctest: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:42 +0000
Message-ID: <479981.patch.6e941a9dfb04@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/6e941a9dfb046d2cc93b218f28f9b0d2c57e6f50
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asynctest/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/asynctest/default.nix b/pkgs/development/python-modules/asynctest/default.nix
index ffd3c0e7bdbf..62333d77a3a5 100644
--- a/pkgs/development/python-modules/asynctest/default.nix
+++ b/pkgs/development/python-modules/asynctest/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   python,
   pythonAtLeast,
 }:
@@ -26,9 +25,6 @@ buildPythonPackage rec {
       --replace "test_events_watched_outside_test_are_ignored" "xtest_events_watched_outside_test_are_ignored"
   '';
 
-  # https://github.com/Martiusweb/asynctest/issues/132
-  doCheck = pythonOlder "3.7";
-
   checkPhase = ''
     ${python.interpreter} -m unittest test
   '';
