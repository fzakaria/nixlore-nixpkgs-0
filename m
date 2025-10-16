From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aioesphomeapi: disable tests on darwin
Date: Thu, 16 Oct 2025 22:10:37 +0000
Message-ID: <452747.patch.f81663034510@nixpkgs.nixlore.dev>
In-Reply-To: <452747@nixpkgs.nixlore.dev>
References: <452747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452747/commits/f81663034510cc01e8d88d91b897ac4da5765fe9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the lack of network sandboxing on darwin parallel builds of this
package, e.g. during nixpkgs-review, leads to conflicting socket binds,
which makes one of the packages fail.

This issues stretches over multiple files, so that it is tedious to
disasble these tests selectivly.
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index c731241cdba1..c23132d65d2e 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -59,6 +60,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # Lack of network sandboxing leads to conflicting listeners when testing
+  # this package e.g. in nixpkgs-review on the two suppoted python package sets.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   disabledTestPaths = [
     # benchmarking requires pytest-codespeed
     "tests/benchmarks"
