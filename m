From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysimplesoap: migrate to pyproject
Date: Sat, 18 Jul 2026 22:13:32 +0000
Message-ID: <543346.patch.5ae7702a2010@nixpkgs.nixlore.dev>
In-Reply-To: <543346@nixpkgs.nixlore.dev>
References: <543346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543346/commits/5ae7702a2010a086375af91b8f1ca0fbee038611
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysimplesoap/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysimplesoap/default.nix b/pkgs/development/python-modules/pysimplesoap/default.nix
index 80eb5b62070d..371def0d12de 100644
--- a/pkgs/development/python-modules/pysimplesoap/default.nix
+++ b/pkgs/development/python-modules/pysimplesoap/default.nix
@@ -4,13 +4,14 @@
   fetchPypi,
   buildPythonPackage,
   m2crypto,
+  setuptools,
   nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "pysimplesoap";
   version = "1.16.2";
-  format = "setuptools";
+  pyproject = true;
 
   passthru.updateScript = nix-update-script { };
 
@@ -20,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-sbv00NCt/5tlIZfWGqG3ZzGtYYhJ4n0o/lyyUJFtZ+E=";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [ m2crypto ];
 
   # Patches necessary for Python 3 compatibility plus bugfixes
