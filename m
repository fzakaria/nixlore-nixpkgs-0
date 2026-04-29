From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inline-snapshot: reduce test dependencies
Date: Wed, 29 Apr 2026 04:10:13 +0000
Message-ID: <514635.patch.f7393efec5db@nixpkgs.nixlore.dev>
In-Reply-To: <514635@nixpkgs.nixlore.dev>
References: <514635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514635/commits/f7393efec5db3eebeda4f057ca6f398b63551a4a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inline-snapshot/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index e7b40504dfbb..56968ab958bb 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -6,7 +6,6 @@
   dirty-equals,
   executing,
   fetchFromGitHub,
-  freezegun,
   hatchling,
   hypothesis,
   isort,
@@ -17,7 +16,6 @@
   pytest-xdist,
   pytestCheckHook,
   rich,
-  time-machine,
   typing-extensions,
 }:
 
@@ -47,7 +45,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    freezegun
     hypothesis
     isort
     pydantic
@@ -55,7 +52,6 @@ buildPythonPackage rec {
     pytest-mock
     pytest-xdist
     pytestCheckHook
-    time-machine
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
