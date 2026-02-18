From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.etcd: 0.5.0-unstable-2023-10-31 -> 0.4.5-unstable-2024-08-09, add correct updateScript
Date: Wed, 18 Feb 2026 02:55:10 +0000
Message-ID: <491589.patch.0c8a0fe8520f@nixpkgs.nixlore.dev>
In-Reply-To: <491589@nixpkgs.nixlore.dev>
References: <491589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491589/commits/0c8a0fe8520f2da45b6fc615d589334c9030b02c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-etcd/default.nix            | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
index def0b49aecaa..8fb53e398d0d 100644
--- a/pkgs/development/python-modules/python-etcd/default.nix
+++ b/pkgs/development/python-modules/python-etcd/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
   setuptools,
   urllib3,
   dnspython,
@@ -14,14 +15,14 @@
 
 buildPythonPackage {
   pname = "python-etcd";
-  version = "0.5.0-unstable-2023-10-31";
+  version = "0.4.5-unstable-2024-08-09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jplana";
     repo = "python-etcd";
-    rev = "5aea0fd4461bd05dd96e4ad637f6be7bceb1cee5";
-    hash = "sha256-eVirStLOPTbf860jfkNMWtGf+r0VygLZRjRDjBMCVKg=";
+    rev = "d2889f7b23feee8797657b19c404f0d4034dd03c";
+    hash = "sha256-osiSeBdZBT3w9pJUBxD7cI9/2T7eiyj6M6+87T8bTj0=";
   };
 
   build-system = [ setuptools ];
@@ -59,6 +60,10 @@ buildPythonPackage {
 
   __darwinAllowLocalNetworking = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Python client for Etcd";
     homepage = "https://github.com/jplana/python-etcd";
