From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] python3Packages.snakemake-interface-storage-plugins: 4.3.2 -> 4.4.1
Date: Thu, 21 May 2026 22:16:42 +0000
Message-ID: <522808.patch.dc2886ac01ba@nixpkgs.nixlore.dev>
In-Reply-To: <522808@nixpkgs.nixlore.dev>
References: <522808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522808/commits/dc2886ac01ba6461342b77162472a3945f2398de
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/snakemake/snakemake-interface-storage-plugins/compare/v4.3.2...v4.4.1
---
 .../default.nix                               | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix b/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix
index c9d157ba6c70..ef946e17490f 100644
--- a/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix
+++ b/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix
@@ -2,42 +2,53 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   poetry-core,
+
+  # dependencies
   humanfriendly,
   reretry,
   snakemake-interface-common,
+  tenacity,
   throttler,
   wrapt,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "snakemake-interface-storage-plugins";
-  version = "4.3.2";
+  version = "4.4.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "snakemake";
     repo = "snakemake-interface-storage-plugins";
-    tag = "v${version}";
-    hash = "sha256-W2cUwc+9jng4IvBuN+m4WqpehA8qElTRb43w3QOIeN0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tqSIJnU1+DPx/GI5/wzMkoxpLyM/k/SO8FtejRv9Zls=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     humanfriendly
     reretry
     snakemake-interface-common
+    tenacity
     throttler
     wrapt
   ];
 
   pythonImportsCheck = [ "snakemake_interface_storage_plugins" ];
 
+  # No tests
+  doCheck = false;
+
   meta = {
-    description = "This package provides a stable interface for interactions between Snakemake and its storage plugins";
+    description = "Stable interface for interactions between Snakemake and its storage plugins";
+    changelog = "https://github.com/snakemake/snakemake-interface-storage-plugins/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/snakemake/snakemake-interface-storage-plugins";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
