From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.deep-chainmap: enable tests
Date: Thu, 23 Jul 2026 18:10:16 +0000
Message-ID: <544946.patch.4c4597a57908@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/4c4597a5790864506b2e9a56f6a657b1480f0966
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deep-chainmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deep-chainmap/default.nix b/pkgs/development/python-modules/deep-chainmap/default.nix
index be67bf1198f1..f022e781c8fd 100644
--- a/pkgs/development/python-modules/deep-chainmap/default.nix
+++ b/pkgs/development/python-modules/deep-chainmap/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   flit-core,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -18,8 +19,7 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
-  # Tests are not published to pypi
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "deep_chainmap" ];
 
