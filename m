From: "Matt Bryant" <git@programsareproofs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] functiontrace: configure nix-update-script
Date: Wed, 25 Nov 2026 22:29:55 +0000
Message-ID: <593322.patch.7a1640853a20@nixpkgs.nixlore.dev>
In-Reply-To: <593322@nixpkgs.nixlore.dev>
References: <593322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593322/commits/7a1640853a20bada2d06be8c37ac533bf19294cf
X-GitHub-Login: tehmatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/functiontrace/default.nix  | 34 +++++++++++++++----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/functiontrace/default.nix b/pkgs/development/python-modules/functiontrace/default.nix
index 9ae9c5ca46eb..4ed6a4150853 100644
--- a/pkgs/development/python-modules/functiontrace/default.nix
+++ b/pkgs/development/python-modules/functiontrace/default.nix
@@ -1,27 +1,47 @@
 {
   lib,
+  aws-lc,
   buildPythonPackage,
+  cargo,
   fetchPypi,
-  setuptools,
-  toml,
   functiontrace-server,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  setuptools,
+  setuptools-rust,
 }:
 
 buildPythonPackage rec {
   pname = "functiontrace";
-  version = "0.5.2";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dVJQ28Z+fohSQOk0rXCCKrhYmBL7QB/CGO/9pBhabFE=";
+    hash = "sha256-eXttNuy0z+q1K9Pt7nkkJyEcnOC5y2UgYau/KE+uxpU=";
   };
 
-  nativeBuildInputs = [
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-MpsQkMNY9VllBeA/FVPYJAqizmY6GWFtnb6O5tTO3/g=";
+  };
+
+  build-system = [
     setuptools
-    toml
+    setuptools-rust
   ];
 
+  nativeBuildInputs = [
+    cargo
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
+  ];
+
+  buildInputs = [ aws-lc ];
+
   pythonImportsCheck = [ "functiontrace" ];
 
   # `functiontrace` needs `functiontrace-server` in its path.
@@ -32,6 +52,8 @@ buildPythonPackage rec {
       --prefix PATH : ${lib.makeBinPath [ functiontrace-server ]}
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://functiontrace.com";
     description = "Python module for Functiontrace";
