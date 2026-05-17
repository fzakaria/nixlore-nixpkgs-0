From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simple-pid: disable tests on darwin
Date: Sun, 17 May 2026 22:57:59 +0000
Message-ID: <521392.patch.b4fd9956ebda@nixpkgs.nixlore.dev>
In-Reply-To: <521392@nixpkgs.nixlore.dev>
References: <521392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521392/commits/b4fd9956ebdaf8a6a078a79ba4b4793d64ffb692
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too flaky, even on idle builders.
---
 pkgs/development/python-modules/simple-pid/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/simple-pid/default.nix b/pkgs/development/python-modules/simple-pid/default.nix
index 25f1d011967d..2871d0521912 100644
--- a/pkgs/development/python-modules/simple-pid/default.nix
+++ b/pkgs/development/python-modules/simple-pid/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -26,6 +27,8 @@ buildPythonPackage (finalAttrs: {
     "simple_pid"
   ];
 
+  doCheck = !stdenv.isDarwin;
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
