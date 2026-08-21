From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jsonmerge: migrate to pyproject
Date: Fri, 21 Aug 2026 21:53:12 +0000
Message-ID: <555210.patch.128c4f1f95d1@nixpkgs.nixlore.dev>
In-Reply-To: <555210@nixpkgs.nixlore.dev>
References: <555210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555210/commits/128c4f1f95d1bd660f22b271b68efc47d7a389df
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonmerge/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonmerge/default.nix b/pkgs/development/python-modules/jsonmerge/default.nix
index 1bcf41ccbcf7..bf8ddf3aefd0 100644
--- a/pkgs/development/python-modules/jsonmerge/default.nix
+++ b/pkgs/development/python-modules/jsonmerge/default.nix
@@ -4,20 +4,23 @@
   fetchPypi,
   jsonschema,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "jsonmerge";
   version = "1.9.2";
 
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-xDdX4BgLDhm3rkwTCtQqB8xYDDGRL2H0gj6Ory+jlKM=";
   };
 
-  propagatedBuildInputs = [ jsonschema ];
+  build-system = [ setuptools ];
+
+  dependencies = [ jsonschema ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
