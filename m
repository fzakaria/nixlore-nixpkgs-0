From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bnnumerizer: migrate to pyproject
Date: Sat, 06 Jun 2026 15:04:52 +0000
Message-ID: <528825.patch.4dbea5a634ac@nixpkgs.nixlore.dev>
In-Reply-To: <528825@nixpkgs.nixlore.dev>
References: <528825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528825/commits/4dbea5a634acfc2098083859d9709af79373bad4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bnnumerizer/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bnnumerizer/default.nix b/pkgs/development/python-modules/bnnumerizer/default.nix
index f9a6a36daa4a..1a0f3eadb8ec 100644
--- a/pkgs/development/python-modules/bnnumerizer/default.nix
+++ b/pkgs/development/python-modules/bnnumerizer/default.nix
@@ -2,18 +2,21 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "bnnumerizer";
   version = "0.0.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Qd9v0Le1GqTsR3a2ZDzt6+5f0R4zXX1W1KIMCFFeXw0=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "bnnumerizer" ];
 
   # https://github.com/mnansary/bnUnicodeNormalizer/issues/10
