From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python313Packages.arrayqueues: enable tests and add pythonImportsCheck
Date: Fri, 22 Aug 2025 21:55:19 +0000
Message-ID: <435997.patch.257a9da3736e@nixpkgs.nixlore.dev>
In-Reply-To: <435997@nixpkgs.nixlore.dev>
References: <435997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435997/commits/257a9da3736e03e3421ffefb5d125d2047dfaca9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arrayqueues/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/arrayqueues/default.nix b/pkgs/development/python-modules/arrayqueues/default.nix
index d9fb2c9bdc93..4d7e03fd6913 100644
--- a/pkgs/development/python-modules/arrayqueues/default.nix
+++ b/pkgs/development/python-modules/arrayqueues/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   numpy,
+  pytestCheckHook,
   setuptools,
 }:
 
@@ -22,6 +23,10 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "arrayqueues" ];
+
   meta = {
     homepage = "https://github.com/portugueslab/arrayqueues";
     description = "Multiprocessing queues for numpy arrays using shared memory";
