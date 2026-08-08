From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.somajo: actually run tests
Date: Sat, 08 Aug 2026 21:53:17 +0000
Message-ID: <550616.patch.354bf6d9b74a@nixpkgs.nixlore.dev>
In-Reply-To: <550616@nixpkgs.nixlore.dev>
References: <550616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550616/commits/354bf6d9b74a55df9f51083c9b14d7388c6892d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also run on Darwin: they pass with the sandbox enabled.
---
 pkgs/development/python-modules/somajo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/somajo/default.nix b/pkgs/development/python-modules/somajo/default.nix
index 5e81f308535a..846f5a69953f 100644
--- a/pkgs/development/python-modules/somajo/default.nix
+++ b/pkgs/development/python-modules/somajo/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildPythonPackage,
+  pytestCheckHook,
   setuptools,
   regex,
 }:
@@ -23,8 +24,7 @@ buildPythonPackage rec {
 
   dependencies = [ regex ];
 
-  # loops forever
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "somajo" ];
 
