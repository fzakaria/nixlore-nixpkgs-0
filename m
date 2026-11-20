From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.pysigma-backend-elasticsearch: relax pysigma
Date: Fri, 20 Nov 2026 13:52:11 +0000
Message-ID: <590869.patch.68d841602a95@nixpkgs.nixlore.dev>
In-Reply-To: <590869@nixpkgs.nixlore.dev>
References: <590869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590869/commits/68d841602a95ab2342566cde9252e45c94ce82ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pysigma-backend-elasticsearch/default.nix               | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix b/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix
index 0bd54cafaffe..aae35172be9a 100644
--- a/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-47jvbbgCtsJC8q7rZVLyZNL77/fcwyQzBup9HVUNY8g=";
   };
 
+  pythonRelaxDeps = [ "pysigma" ];
+
   build-system = [ poetry-core ];
 
   dependencies = [ pysigma ];
@@ -33,10 +35,10 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # Starting with 2.0.0 all tests require network access
+  # All tests require network access
   doCheck = false;
 
-  #pythonImportsCheck = [ "sigma.backends.elasticsearch" ];
+  pythonImportsCheck = [ "sigma.backends.elasticsearch" ];
 
   meta = {
     description = "Library to support Elasticsearch for pySigma";
