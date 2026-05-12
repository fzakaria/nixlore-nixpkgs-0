From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiotarfile: skip tests on python 3.14
Date: Tue, 12 May 2026 07:05:49 +0000
Message-ID: <519283.patch.1bb8e5da7c1e@nixpkgs.nixlore.dev>
In-Reply-To: <519283@nixpkgs.nixlore.dev>
References: <519283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519283/commits/1bb8e5da7c1ee426696402290c34ec19bf4b297b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
