From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pystemd: fix build
Date: Thu, 05 Mar 2026 08:57:51 +0000
Message-ID: <496825.patch.8c56edca9dad@nixpkgs.nixlore.dev>
In-Reply-To: <496825@nixpkgs.nixlore.dev>
References: <496825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496825/commits/8c56edca9dad1ba18c4dff0971ad9780b9632c9b
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regressed in cdf2296ce4e8c576b4a715d2c267af3700d6308c, which landed in
https://github.com/NixOS/nixpkgs/pull/482364.
Fixes #496811.
---
 pkgs/development/python-modules/pystemd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pystemd/default.nix b/pkgs/development/python-modules/pystemd/default.nix
index b193fb80a5f0..210132ca92ca 100644
--- a/pkgs/development/python-modules/pystemd/default.nix
+++ b/pkgs/development/python-modules/pystemd/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     "test_version.py" # Requires cstq which is not in nixpkgs
+    "test_pickle.py" # fails with "Could not open a bus to DBus"
   ];
 
   pythonImportsCheck = [ "pystemd" ];
