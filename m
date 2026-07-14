From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] rocqPackages.stdpp: merge with coqPackages.stdpp
Date: Tue, 14 Jul 2026 13:28:42 +0000
Message-ID: <541797.patch.8f7f02caade4@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797/commits/8f7f02caade42f612c7e3b76662fa3d103729d1b
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/coq-modules/stdpp/default.nix | 65 -------------------
 .../rocq-modules/stdpp/default.nix            | 18 +++++
 pkgs/top-level/coq-packages.nix               |  2 +-
 3 files changed, 19 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/development/coq-modules/stdpp/default.nix

diff --git a/pkgs/development/coq-modules/stdpp/default.nix b/pkgs/development/coq-modules/stdpp/default.nix
deleted file mode 100644
index 9f61637ce0ce..000000000000
--- a/pkgs/development/coq-modules/stdpp/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  mkCoqDerivation,
-  coq,
-  stdlib,
-  version ? null,
-}:
-
-let
-  derivation = mkCoqDerivation {
-    pname = "stdpp";
-    inherit version;
-    domain = "gitlab.mpi-sws.org";
-    owner = "iris";
-    defaultVersion =
-      let
-        case = case: out: { inherit case out; };
-      in
-      with lib.versions;
-      lib.switch coq.coq-version [
-        (case (range "8.19" "9.1") "1.12.0")
-        (case (range "8.18" "8.19") "1.10.0")
-        (case (range "8.16" "8.18") "1.9.0")
-        (case (range "8.13" "8.17") "1.8.0")
-        (case (range "8.12" "8.14") "1.6.0")
-        (case (range "8.11" "8.13") "1.5.0")
-        (case (range "8.8" "8.10") "1.4.0")
-      ] null;
-    release."1.12.0".hash = "sha256-2o8YMkKbXrKHwtfpkdAovxl+2NZZk958GjSSd9wcEIU=";
-    release."1.11.0".hash = "sha256-yqnkaA5gUdZBJZ3JnvPYh11vKQRl0BAnior1yGowG7k=";
-    release."1.10.0".hash = "sha256-bfynevIKxAltvt76lsqVxBmifFkzEhyX8lRgTKxr21I=";
-    release."1.9.0".hash = "sha256-OXeB+XhdyzWMp5Karsz8obp0rTeMKrtG7fu/tmc9aeI=";
-    release."1.8.0".hash = "sha256-VkIGBPHevHeHCo/Q759Q7y9WyhSF/4SMht4cOPuAXHU=";
-    release."1.7.0".hash = "sha256:0447wbzm23f9rl8byqf6vglasfn6c1wy6cxrrwagqjwsh3i5lx8y";
-    release."1.6.0".hash = "sha256:1l1w6srzydjg0h3f4krrfgvz455h56shyy2lbcnwdbzjkahibl7v";
-    release."1.5.0".hash = "sha256:1ym0fy620imah89p8b6rii8clx2vmnwcrbwxl3630h24k42092nf";
-    release."1.4.0".hash = "sha256:1m6c7ibwc99jd4cv14v3r327spnfvdf3x2mnq51f9rz99rffk68r";
-    releaseRev = v: "coq-stdpp-${v}";
-
-    propagatedBuildInputs = [ stdlib ];
-
-    preBuild = ''
-      if [[ -f coq-lint.sh ]]
-      then patchShebangs coq-lint.sh
-      fi
-    '';
-
-    meta = {
-      description = "Extended “Standard Library” for Coq";
-      license = lib.licenses.bsd3;
-      maintainers = [
-        lib.maintainers.vbgl
-        lib.maintainers.ineol
-      ];
-    };
-  };
-in
-# this is just a wrapper for rocqPackages.stdpp for Rocq >= 9.0
-if coq.rocqPackages ? stdpp then
-  coq.rocqPackages.stdpp.override {
-    inherit version stdlib;
-    inherit (coq.rocqPackages) rocq-core;
-  }
-else
-  derivation
diff --git a/pkgs/development/rocq-modules/stdpp/default.nix b/pkgs/development/rocq-modules/stdpp/default.nix
index 89c1b1eae2c9..2c32d70f171d 100644
--- a/pkgs/development/rocq-modules/stdpp/default.nix
+++ b/pkgs/development/rocq-modules/stdpp/default.nix
@@ -18,8 +18,24 @@ mkRocqDerivation {
     with lib.versions;
     lib.switch rocq-core.rocq-version [
       (case (range "9.0" "9.3") "1.13.0")
+      (case (range "8.19" "9.1") "1.12.0")
+      (case (range "8.18" "8.19") "1.10.0")
+      (case (range "8.16" "8.18") "1.9.0")
+      (case (range "8.13" "8.17") "1.8.0")
+      (case (range "8.12" "8.14") "1.6.0")
+      (case (range "8.11" "8.13") "1.5.0")
+      (case (range "8.8" "8.10") "1.4.0")
     ] null;
   release."1.13.0".sha256 = "sha256-kj8oBzarsLB4DDQ43yz4ViQbyzuISqext28wC2Fh3Sw=";
+  release."1.12.0".hash = "sha256-2o8YMkKbXrKHwtfpkdAovxl+2NZZk958GjSSd9wcEIU=";
+  release."1.11.0".hash = "sha256-yqnkaA5gUdZBJZ3JnvPYh11vKQRl0BAnior1yGowG7k=";
+  release."1.10.0".hash = "sha256-bfynevIKxAltvt76lsqVxBmifFkzEhyX8lRgTKxr21I=";
+  release."1.9.0".hash = "sha256-OXeB+XhdyzWMp5Karsz8obp0rTeMKrtG7fu/tmc9aeI=";
+  release."1.8.0".hash = "sha256-VkIGBPHevHeHCo/Q759Q7y9WyhSF/4SMht4cOPuAXHU=";
+  release."1.7.0".hash = "sha256:0447wbzm23f9rl8byqf6vglasfn6c1wy6cxrrwagqjwsh3i5lx8y";
+  release."1.6.0".hash = "sha256:1l1w6srzydjg0h3f4krrfgvz455h56shyy2lbcnwdbzjkahibl7v";
+  release."1.5.0".hash = "sha256:1ym0fy620imah89p8b6rii8clx2vmnwcrbwxl3630h24k42092nf";
+  release."1.4.0".hash = "sha256:1m6c7ibwc99jd4cv14v3r327spnfvdf3x2mnq51f9rz99rffk68r";
   releaseRev = v: "stdpp-${v}";
 
   propagatedBuildInputs = [ stdlib ];
@@ -30,6 +46,8 @@ mkRocqDerivation {
     fi
   '';
 
+  useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "1.12.0" v;
+
   meta = {
     description = "Extended “Standard Library” for Rocq";
     license = lib.licenses.bsd3;
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 247c9e09a455..79bb123762b3 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -231,7 +231,7 @@ let
       stalmarck-tactic = callPackage ../development/coq-modules/stalmarck { };
       stalmarck = self.stalmarck-tactic.stalmarck;
       stdlib = callPackage ../development/rocq-modules/stdlib { };
-      stdpp = callPackage ../development/coq-modules/stdpp { };
+      stdpp = callPackage ../development/rocq-modules/stdpp { };
       StructTact = callPackage ../development/coq-modules/StructTact { };
       tlc = callPackage ../development/coq-modules/tlc { };
       topology = callPackage ../development/coq-modules/topology { };
