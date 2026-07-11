From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.testtools: use setuptools_80
Date: Sat, 11 Jul 2026 08:44:36 +0000
Message-ID: <540677.patch.363a02cfdd61@nixpkgs.nixlore.dev>
In-Reply-To: <540677@nixpkgs.nixlore.dev>
References: <540677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540677/commits/363a02cfdd61a2240222bd33511ae85fa95fe3a3
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For jenkins-job-builder.
---
 pkgs/development/python-modules/testtools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testtools/default.nix b/pkgs/development/python-modules/testtools/default.nix
index e1c2cfc6e0bf..4698ddc987b2 100644
--- a/pkgs/development/python-modules/testtools/default.nix
+++ b/pkgs/development/python-modules/testtools/default.nix
@@ -9,7 +9,7 @@
   hatch-vcs,
 
   # dependencies
-  setuptools,
+  setuptools_80,
 }:
 
 buildPythonPackage rec {
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   pythonRemoveDeps = [ "fixtures" ];
 
-  propagatedBuildInputs = lib.optionals (pythonAtLeast "3.12") [ setuptools ];
+  propagatedBuildInputs = lib.optionals (pythonAtLeast "3.12") [ setuptools_80 ];
 
   # testscenarios has a circular dependency on testtools
   doCheck = false;
