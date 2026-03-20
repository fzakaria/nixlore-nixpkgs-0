From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bubop: fix build
Date: Fri, 20 Mar 2026 00:25:20 +0000
Message-ID: <501474.patch.aed7a13afc8d@nixpkgs.nixlore.dev>
In-Reply-To: <501474@nixpkgs.nixlore.dev>
References: <501474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501474/commits/aed7a13afc8d966dac0a8cd5eee6dbf57b8ef2c5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bubop/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bubop/default.nix b/pkgs/development/python-modules/bubop/default.nix
index 6cf70dc32448..9681842fb28a 100644
--- a/pkgs/development/python-modules/bubop/default.nix
+++ b/pkgs/development/python-modules/bubop/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
+  poetry-dynamic-versioning,
   loguru,
   python-dateutil,
   pyyaml,
@@ -24,14 +25,14 @@ buildPythonPackage rec {
 
   postPatch = ''
     # Those versions seems to work with `bubop`.
-    substituteInPlace pyproject.toml \
-    --replace-fail 'loguru = "^0.5.3"' 'loguru = "^0.7"' \
-    --replace-fail 'PyYAML = "~5.3.1"' 'PyYAML = "^6.0"'
   '';
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     loguru
     python-dateutil
     pyyaml
