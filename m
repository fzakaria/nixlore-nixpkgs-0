From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.pytest-subtests: add pytest as build input for import check
Date: Tue, 04 Nov 2025 18:56:27 +0000
Message-ID: <458558.patch.7c0d421bf17b@nixpkgs.nixlore.dev>
In-Reply-To: <458558@nixpkgs.nixlore.dev>
References: <458558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458558/commits/7c0d421bf17b1f068c164a803ea8eaef83a5bcd7
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-subtests/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-subtests/default.nix b/pkgs/development/python-modules/pytest-subtests/default.nix
index 2826f917cee1..c86f8790c06d 100644
--- a/pkgs/development/python-modules/pytest-subtests/default.nix
+++ b/pkgs/development/python-modules/pytest-subtests/default.nix
@@ -13,6 +13,7 @@
 
   # tests
   pytestCheckHook,
+  pytest,
 }:
 
 buildPythonPackage rec {
@@ -35,6 +36,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ attrs ];
 
+  buildInputs = [ pytest ];
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pytest_subtests" ];
