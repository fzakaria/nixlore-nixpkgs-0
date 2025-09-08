From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-asyncio: add backports.asyncio.runner to dependencies for python 3.10
Date: Mon, 08 Sep 2025 16:25:42 +0000
Message-ID: <441246.patch.a45b1f58a30b@nixpkgs.nixlore.dev>
In-Reply-To: <441246@nixpkgs.nixlore.dev>
References: <441246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441246/commits/a45b1f58a30b5c8d4e8676da1087835b7e050f26
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-asyncio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
index 5ac0fdc37f87..a251f89fc5de 100644
--- a/pkgs/development/python-modules/pytest-asyncio/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/default.nix
@@ -3,8 +3,10 @@
   buildPythonPackage,
   callPackage,
   fetchFromGitHub,
+  pythonOlder,
   pytest,
   setuptools-scm,
+  backports-asyncio-runner,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +29,9 @@ buildPythonPackage rec {
   build-system = [ setuptools-scm ];
 
   buildInputs = [ pytest ];
+  dependencies = lib.optionals (pythonOlder "3.11") [
+    backports-asyncio-runner
+  ];
 
   postInstall = ''
     mkdir $testout
