From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiotarfile: skip tests on python 3.14
Date: Mon, 25 May 2026 01:49:08 +0000
Message-ID: <523836.patch.0d3b353aaf7a@nixpkgs.nixlore.dev>
In-Reply-To: <523836@nixpkgs.nixlore.dev>
References: <523836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523836/commits/0d3b353aaf7a9cb1b7f0237c28dd346b6b9eff73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bb8e5da7c1ee426696402290c34ec19bf4b297b)
---
 pkgs/development/python-modules/aiotarfile/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/aiotarfile/default.nix b/pkgs/development/python-modules/aiotarfile/default.nix
index 84068164ee63..6234535a9836 100644
--- a/pkgs/development/python-modules/aiotarfile/default.nix
+++ b/pkgs/development/python-modules/aiotarfile/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  pythonOlder,
   unittestCheckHook,
   cargo,
   rustc,
@@ -36,6 +37,9 @@ buildPythonPackage rec {
 
   unittestFlagsArray = [ "tests/" ]; # Not sure why it isn't autodiscovered
 
+  # pyo3-asyncio 0.20 segfaults on the python 3.14 interpreter state.
+  doCheck = pythonOlder "3.14";
+
   pythonImportsCheck = [ "aiotarfile" ];
 
   meta = {
