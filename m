From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coqPackages.simple-io: disable broken versions
Date: Wed, 29 Jul 2026 07:53:15 +0000
Message-ID: <547005.patch.69904f2e6a80@nixpkgs.nixlore.dev>
In-Reply-To: <547005@nixpkgs.nixlore.dev>
References: <547005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547005/commits/69904f2e6a80969ceafb4aabcd6e84bc516f42c6
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for Coq 8.20 by pinning dune to version 3.21.
---
 .../coq-modules/simple-io/default.nix         | 88 ++++++++++---------
 1 file changed, 47 insertions(+), 41 deletions(-)

diff --git a/pkgs/development/coq-modules/simple-io/default.nix b/pkgs/development/coq-modules/simple-io/default.nix
index 1aeaa3e7293a..4a92feef93c1 100644
--- a/pkgs/development/coq-modules/simple-io/default.nix
+++ b/pkgs/development/coq-modules/simple-io/default.nix
@@ -1,56 +1,62 @@
 {
   lib,
   callPackage,
-  mkCoqDerivation,
+  mkRocqDerivation,
   coq,
+  dune,
   ExtLib,
   version ? null,
 }:
 
-(mkCoqDerivation {
-  pname = "simple-io";
-  owner = "Lysxia";
-  repo = "coq-simple-io";
-  inherit version;
-  defaultVersion =
-    let
-      case = case: out: { inherit case out; };
-    in
-    with lib.versions;
-    lib.switch coq.coq-version [
-      (case (range "8.17" "9.1") "1.11.0")
-      (case (range "8.11" "8.19") "1.8.0")
-      (case (range "8.7" "8.13") "1.3.0")
-    ] null;
-  release."1.11.0".hash = "sha256-sgbH7eI4TPHOQ5qBvM6x7G3j8B40HSEMEzFaN1G9VEw=";
-  release."1.10.0".hash = "sha256-67cBhLvRMWLWBL7NXK1zZTQC4PtSKu9qtesU4SqKkOw=";
-  release."1.8.0".hash = "sha256-3ADNeXrBIpYRlfUW+LkLHUWV1w1HFrVc/TZISMuwvRY=";
-  release."1.7.0".hash = "sha256:1a1q9x2abx71hqvjdai3n12jxzd49mhf3nqqh3ya2ssl2lj609ci";
-  release."1.3.0".hash = "sha256:1yp7ca36jyl9kz35ghxig45x6cd0bny2bpmy058359p94wc617ax";
-  mlPlugin = true;
-  nativeBuildInputs = [ coq.ocamlPackages.cppo ];
-  propagatedBuildInputs = [
-    ExtLib
-  ]
-  ++ (with coq.ocamlPackages; [
-    ocaml
-    findlib
-    ocamlbuild
-  ]);
+(mkRocqDerivation.override
+  (lib.optionalAttrs (coq.coq-version == "8.20") { dune = dune.override { version = "3.21.1"; }; })
+  {
+    useCoq = true;
+    namePrefix = [ "coq" ];
+    pname = "simple-io";
+    owner = "Lysxia";
+    repo = "coq-simple-io";
+    inherit version;
+    defaultVersion =
+      let
+        case = case: out: { inherit case out; };
+      in
+      with lib.versions;
+      lib.switch coq.coq-version [
+        (case (range "8.20" "9.1") "1.11.0")
+        (case (range "8.11" "8.16") "1.8.0")
+        (case (range "8.10" "8.13") "1.3.0")
+      ] null;
+    release."1.11.0".hash = "sha256-sgbH7eI4TPHOQ5qBvM6x7G3j8B40HSEMEzFaN1G9VEw=";
+    release."1.10.0".hash = "sha256-67cBhLvRMWLWBL7NXK1zZTQC4PtSKu9qtesU4SqKkOw=";
+    release."1.8.0".hash = "sha256-3ADNeXrBIpYRlfUW+LkLHUWV1w1HFrVc/TZISMuwvRY=";
+    release."1.7.0".hash = "sha256:1a1q9x2abx71hqvjdai3n12jxzd49mhf3nqqh3ya2ssl2lj609ci";
+    release."1.3.0".hash = "sha256:1yp7ca36jyl9kz35ghxig45x6cd0bny2bpmy058359p94wc617ax";
+    mlPlugin = true;
+    nativeBuildInputs = [ coq.ocamlPackages.cppo ];
+    propagatedBuildInputs = [
+      ExtLib
+    ]
+    ++ (with coq.ocamlPackages; [
+      ocaml
+      findlib
+      ocamlbuild
+    ]);
 
-  doCheck = true;
-  checkTarget = "test";
+    doCheck = true;
+    checkTarget = "test";
 
-  useDuneifVersion = v: (lib.versionAtLeast v "1.10.0" || v == "dev");
+    useDuneifVersion = v: (lib.versionAtLeast v "1.10.0" || v == "dev");
 
-  passthru.tests.HelloWorld = callPackage ./test.nix { };
+    passthru.tests.HelloWorld = callPackage ./test.nix { };
 
-  meta = {
-    description = "Purely functional IO for Coq";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.vbgl ];
-  };
-}).overrideAttrs
+    meta = {
+      description = "Purely functional IO for Coq";
+      license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.vbgl ];
+    };
+  }
+).overrideAttrs
   (
     o:
     lib.optionalAttrs (lib.versionAtLeast o.version "1.8.0" || o.version == "dev") {
