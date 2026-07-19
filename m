From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.altgraph: migrate to pyproject
Date: Sun, 19 Jul 2026 00:27:34 +0000
Message-ID: <543367.patch.d1d9e12dd66c@nixpkgs.nixlore.dev>
In-Reply-To: <543367@nixpkgs.nixlore.dev>
References: <543367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543367/commits/d1d9e12dd66c3443bc893c2736f2669661e2a0ea
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/altgraph/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/altgraph/default.nix b/pkgs/development/python-modules/altgraph/default.nix
index 153e265f8609..b0f0070f4a92 100644
--- a/pkgs/development/python-modules/altgraph/default.nix
+++ b/pkgs/development/python-modules/altgraph/default.nix
@@ -9,18 +9,14 @@ buildPythonPackage rec {
   pname = "altgraph";
   version = "0.17.5";
 
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-yHs5XdEvq96cmVc6l0nWfajSnvneASXH9TZpm0qbyec=";
   };
 
-  dependencies = [
-    # setuptools in dependencies is intentional
-    # https://github.com/ronaldoussoren/altgraph/issues/21
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   pythonImportsCheck = [ "altgraph" ];
 
