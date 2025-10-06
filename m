From: "Emil J. Tywoniak" <emil@tywoniak.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusesoc: 2.2.1 -> 2.4.4
Date: Mon, 06 Oct 2025 15:55:30 +0000
Message-ID: <449179.patch.795045997470@nixpkgs.nixlore.dev>
In-Reply-To: <449179@nixpkgs.nixlore.dev>
References: <449179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449179/commits/79504599747018fa623ee4c1cb9bd9c9f4c989c9
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/fusesoc/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/fusesoc/default.nix b/pkgs/tools/package-management/fusesoc/default.nix
index d0bc6297d8fc..34559c7614e2 100644
--- a/pkgs/tools/package-management/fusesoc/default.nix
+++ b/pkgs/tools/package-management/fusesoc/default.nix
@@ -12,15 +12,16 @@
   simplesat,
   ipyxact,
   setuptools-scm,
+  argcomplete,
 }:
 buildPythonPackage rec {
   pname = "fusesoc";
-  version = "2.2.1";
-  format = "setuptools";
+  version = "2.4.4";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-M36bXBgY8hR33AVDlHoH8PZJG2Bi0KOEI07IMns7R4w=";
+    hash = "sha256-SE28RM4AK2kBQ58Ah+eWN+VZTgX856IAApgCgZNSLgM=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
@@ -32,6 +33,7 @@ buildPythonPackage rec {
     pyyaml
     simplesat
     ipyxact
+    argcomplete
   ];
 
   pythonImportsCheck = [ "fusesoc" ];
