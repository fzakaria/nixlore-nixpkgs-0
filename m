From: "Alex Krantz" <alex@krantz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.python-kadmin-rs: 0.6.3 -> 0.7.0
Date: Fri, 30 Jan 2026 01:51:05 +0000
Message-ID: <485210.patch.1c5484ef9b2b@nixpkgs.nixlore.dev>
In-Reply-To: <485210@nixpkgs.nixlore.dev>
References: <485210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485210/commits/1c5484ef9b2b3df8ce2ca122453783f9da93f1e1
X-GitHub-Login: akrantz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-kadmin-rs/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
index 7694ed48dc34..252d579cfb26 100644
--- a/pkgs/development/python-modules/python-kadmin-rs/default.nix
+++ b/pkgs/development/python-modules/python-kadmin-rs/default.nix
@@ -10,26 +10,23 @@
   rustc,
   pkg-config,
   sccache,
-  setuptools,
-  setuptools-rust,
-  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "python-kadmin-rs";
-  version = "0.6.3";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "authentik-community";
     repo = "kadmin-rs";
     rev = "kadmin/version/${version}";
-    hash = "sha256-ofoxgaTflem/QG/aQc6M5oxrUl/YoLHzDWlNyeVr0H8=";
+    hash = "sha256-7aRbpQblRFoCmuZJgm2mrGoUNL0BBcIpzlKblCnHVPc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-mSwuR8TCljPYgVhguZiu2fXprCl+IEyZxE7ML+FBI98=";
+    hash = "sha256-dzTcB5GfeUbgikznq4YFEzZ75z0zvz4I1/+5UCQ0e2o=";
   };
 
   buildInputs = [
@@ -42,19 +39,13 @@ buildPythonPackage rec {
     pythonImportsCheckHook
     rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
     cargo
     rustc
   ];
 
-  build-system = [
-    setuptools
-    setuptools-rust
-    setuptools-scm
-  ];
-
   pythonImportsCheck = [
     "kadmin"
-    "kadmin_local"
   ];
 
   meta = {
