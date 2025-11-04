From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.pytest-lazy-fixture: add pytest as build input for import check
Date: Tue, 04 Nov 2025 18:56:26 +0000
Message-ID: <458558.patch.856e08849c74@nixpkgs.nixlore.dev>
In-Reply-To: <458558@nixpkgs.nixlore.dev>
References: <458558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458558/commits/856e08849c749f586e4e6d282b632a17b1c6eb2e
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-lazy-fixture/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-lazy-fixture/default.nix b/pkgs/development/python-modules/pytest-lazy-fixture/default.nix
index 64afaa0d0786..da332c8246f4 100644
--- a/pkgs/development/python-modules/pytest-lazy-fixture/default.nix
+++ b/pkgs/development/python-modules/pytest-lazy-fixture/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  pytest,
   pytestCheckHook,
 }:
 
@@ -26,6 +27,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytest_lazyfixture" ];
 
+  buildInputs = [ pytest ];
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
