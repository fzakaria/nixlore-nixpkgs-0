From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pygments-style-github: migrate to pyproject
Date: Sun, 02 Aug 2026 21:27:54 +0000
Message-ID: <548576.patch.7d5aed1a4a20@nixpkgs.nixlore.dev>
In-Reply-To: <548576@nixpkgs.nixlore.dev>
References: <548576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548576/commits/7d5aed1a4a20530df669215803d3ed8258025ae1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygments-style-github/default.nix     | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygments-style-github/default.nix b/pkgs/development/python-modules/pygments-style-github/default.nix
index 6e311d49f09a..f6467185e07d 100644
--- a/pkgs/development/python-modules/pygments-style-github/default.nix
+++ b/pkgs/development/python-modules/pygments-style-github/default.nix
@@ -3,23 +3,26 @@
   buildPythonPackage,
   fetchPypi,
   pygments,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pygments-style-github";
   version = "0.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-D8q9IxR9VMhiQPYhZ4xTyZin3vqg0naRHB8t7wpF9Kc=";
   };
 
+  build-system = [ setuptools ];
+
+  dependencies = [ pygments ];
+
   # no tests exist on upstream repo
   doCheck = false;
 
-  propagatedBuildInputs = [ pygments ];
-
   pythonImportsCheck = [ "pygments_style_github" ];
 
   meta = {
