From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.neo4j: Set correct version in _meta.py
Date: Sun, 15 Nov 2026 01:53:34 +0000
Message-ID: <588431.patch.36aee0c61a9b@nixpkgs.nixlore.dev>
In-Reply-To: <588431@nixpkgs.nixlore.dev>
References: <588431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588431/commits/36aee0c61a9bb710cd5fdc6387f7fe7fa1fb6148
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The field is marked to be overridden on build.
Some dependant packages verify the version during runtime to alter
behavior.
---
 pkgs/development/python-modules/neo4j/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/neo4j/default.nix b/pkgs/development/python-modules/neo4j/default.nix
index 3208c67fde8d..f168d07e2bbe 100644
--- a/pkgs/development/python-modules/neo4j/default.nix
+++ b/pkgs/development/python-modules/neo4j/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools == 84.0.0" "setuptools" \
       --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'
+    sed -i 's/^version = .*/version = "'${finalAttrs.version}'"/g' "src/neo4j/_meta.py"
   '';
 
   build-system = [ setuptools ];
