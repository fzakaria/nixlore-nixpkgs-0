From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.squarify: migrate to pyproject
Date: Tue, 04 Aug 2026 16:07:00 +0000
Message-ID: <549192.patch.db7ab7aa6e2d@nixpkgs.nixlore.dev>
In-Reply-To: <549192@nixpkgs.nixlore.dev>
References: <549192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549192/commits/db7ab7aa6e2d44bc0b862d3bc768840a9c58a440
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/squarify/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/squarify/default.nix b/pkgs/development/python-modules/squarify/default.nix
index 971c5d6b4a21..1d847a5cc261 100644
--- a/pkgs/development/python-modules/squarify/default.nix
+++ b/pkgs/development/python-modules/squarify/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  setuptools,
   pytestCheckHook,
   matplotlib,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "squarify";
   version = "0.4.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "laserson";
@@ -18,9 +19,11 @@ buildPythonPackage rec {
     hash = "sha256-zSv+6xT9H4WyShRnwjjcNMjY19AFlQ6bw9Mh9p2rL08=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
-  propagatedBuildInputs = [ matplotlib ];
+  dependencies = [ matplotlib ];
 
   pythonImportsCheck = [ "squarify" ];
 
