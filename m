From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.cppy: add setuptools build input for import check
Date: Tue, 04 Nov 2025 18:56:24 +0000
Message-ID: <458558.patch.02d1d381ffa5@nixpkgs.nixlore.dev>
In-Reply-To: <458558@nixpkgs.nixlore.dev>
References: <458558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458558/commits/02d1d381ffa5d6bb2bfdd5e333be686984cc4fae
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decided not to add it as a propagated build input because it probably
should be added at the dependent's level.
---
 pkgs/development/python-modules/cppy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cppy/default.nix b/pkgs/development/python-modules/cppy/default.nix
index 14fc793caaba..f3e4996e4f1c 100644
--- a/pkgs/development/python-modules/cppy/default.nix
+++ b/pkgs/development/python-modules/cppy/default.nix
@@ -5,6 +5,7 @@
   pythonOlder,
   pytestCheckHook,
   setuptools-scm,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -23,6 +24,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools-scm ];
 
+  buildInputs = [ setuptools ];
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "cppy" ];
