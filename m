From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] rocqPackages.iris: merge with coqPackages.iris
Date: Tue, 14 Jul 2026 13:28:34 +0000
Message-ID: <541797.patch.a38b849ba4d6@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797/commits/a38b849ba4d688b8de2580eddb9f1c2653192ff4
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/iris/default.nix | 65 ---------------
 .../development/rocq-modules/iris/default.nix | 83 +++++++++++--------
 pkgs/top-level/coq-packages.nix               |  2 +-
 3 files changed, 51 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/development/coq-modules/iris/default.nix

diff --git a/pkgs/development/coq-modules/iris/default.nix b/pkgs/development/coq-modules/iris/default.nix
deleted file mode 100644
index faa48096f836..000000000000
--- a/pkgs/development/coq-modules/iris/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  mkCoqDerivation,
-  coq,
-  stdpp,
-  version ? null,
-}:
-
-let
-  derivation = mkCoqDerivation {
-    pname = "iris";
-    domain = "gitlab.mpi-sws.org";
-    owner = "iris";
-    inherit version;
-    defaultVersion =
-      let
-        case = case: out: { inherit case out; };
-      in
-      with lib.versions;
-      lib.switch coq.coq-version [
-        (case (range "8.19" "9.1") "4.4.0")
-        (case (range "8.18" "8.19") "4.2.0")
-        (case (range "8.16" "8.18") "4.1.0")
-        (case (range "8.13" "8.17") "4.0.0")
-        (case (range "8.12" "8.14") "3.5.0")
-        (case (range "8.11" "8.13") "3.4.0")
-        (case (range "8.9" "8.10") "3.3.0")
-      ] null;
-    release."4.4.0".hash = "sha256-zpuaIdH2ScOuZB0Vt1TEHAbsmcT1DyoDsJpftT1M7qw=";
-    release."4.3.0".hash = "sha256-3qhjiFI+A3I3fD8rFfJL5Hek77wScfn/FNNbDyGqA1k=";
-    release."4.2.0".hash = "sha256-HuiHIe+5letgr1NN1biZZFq0qlWUbFmoVI7Q91+UIfM=";
-    release."4.1.0".hash = "sha256-nTZUeZOXiH7HsfGbMKDE7vGrNVCkbMaWxdMWUcTUNlo=";
-    release."4.0.0".hash = "sha256-Jc9TmgGvkiDaz9IOoExyeryU1E+Q37GN24NIM397/Gg=";
-    release."3.6.0".hash = "sha256:02vbq597fjxd5znzxdb54wfp36412wz2d4yash4q8yddgl1kakmj";
-    release."3.5.0".hash = "sha256:0hh14m0anfcv65rxm982ps2vp95vk9fwrpv4br8bxd9vz0091d70";
-    release."3.4.0".hash = "sha256:0vdc2mdqn5jjd6yz028c0c6blzrvpl0c7apx6xas7ll60136slrb";
-    release."3.3.0".hash = "sha256:0az4gkp5m8sq0p73dlh0r7ckkzhk7zkg5bndw01bdsy5ywj0vilp";
-    releaseRev = v: "iris-${v}";
-
-    propagatedBuildInputs = [ stdpp ];
-
-    preBuild = ''
-      if [[ -f coq-lint.sh ]]
-      then patchShebangs coq-lint.sh
-      fi
-    '';
-
-    meta = {
-      description = "Coq development of the Iris Project";
-      license = lib.licenses.bsd3;
-      maintainers = [
-        lib.maintainers.vbgl
-        lib.maintainers.ineol
-      ];
-    };
-  };
-in
-# this is just a wrapper for rocqPackages.iris for Rocq >= 9.0
-if coq.rocqPackages ? iris then
-  coq.rocqPackages.iris.override {
-    inherit version stdpp;
-    inherit (coq.rocqPackages) rocq-core;
-  }
-else
-  derivation
diff --git a/pkgs/development/rocq-modules/iris/default.nix b/pkgs/development/rocq-modules/iris/default.nix
index b81ab29fa8bc..b72d89b48340 100644
--- a/pkgs/development/rocq-modules/iris/default.nix
+++ b/pkgs/development/rocq-modules/iris/default.nix
@@ -1,45 +1,62 @@
 {
   lib,
   mkRocqDerivation,
-  stdlib,
   rocq-core,
   stdpp,
   version ? null,
 }:
 
-mkRocqDerivation {
-  pname = "iris";
-  domain = "gitlab.mpi-sws.org";
-  owner = "iris";
-  inherit version;
-  defaultVersion =
-    let
-      case = case: out: { inherit case out; };
-    in
-    with lib.versions;
-    lib.switch rocq-core.rocq-version [
-      (case (range "9.0" "9.3") "4.5.0")
-    ] null;
-  release."4.5.0".sha256 = "sha256-oGqo+W1prLtAwRwo2U15VGhmrkDIPPE6uMbNrTa8iAQ=";
-  releaseRev = v: "iris-${v}";
+let
+  derivation = mkRocqDerivation {
+    pname = "iris";
+    domain = "gitlab.mpi-sws.org";
+    owner = "iris";
+    inherit version;
+    defaultVersion =
+      let
+        case = case: out: { inherit case out; };
+      in
+      with lib.versions;
+      lib.switch rocq-core.rocq-version [
+        (case (range "9.0" "9.3") "4.5.0")
+        (case (range "8.19" "9.1") "4.4.0")
+        (case (range "8.18" "8.19") "4.2.0")
+        (case (range "8.16" "8.18") "4.1.0")
+        (case (range "8.13" "8.17") "4.0.0")
+        (case (range "8.12" "8.14") "3.5.0")
+        (case (range "8.11" "8.13") "3.4.0")
+        (case (range "8.9" "8.10") "3.3.0")
+      ] null;
+    release."4.5.0".sha256 = "sha256-oGqo+W1prLtAwRwo2U15VGhmrkDIPPE6uMbNrTa8iAQ=";
+    release."4.4.0".hash = "sha256-zpuaIdH2ScOuZB0Vt1TEHAbsmcT1DyoDsJpftT1M7qw=";
+    release."4.3.0".hash = "sha256-3qhjiFI+A3I3fD8rFfJL5Hek77wScfn/FNNbDyGqA1k=";
+    release."4.2.0".hash = "sha256-HuiHIe+5letgr1NN1biZZFq0qlWUbFmoVI7Q91+UIfM=";
+    release."4.1.0".hash = "sha256-nTZUeZOXiH7HsfGbMKDE7vGrNVCkbMaWxdMWUcTUNlo=";
+    release."4.0.0".hash = "sha256-Jc9TmgGvkiDaz9IOoExyeryU1E+Q37GN24NIM397/Gg=";
+    release."3.6.0".hash = "sha256:02vbq597fjxd5znzxdb54wfp36412wz2d4yash4q8yddgl1kakmj";
+    release."3.5.0".hash = "sha256:0hh14m0anfcv65rxm982ps2vp95vk9fwrpv4br8bxd9vz0091d70";
+    release."3.4.0".hash = "sha256:0vdc2mdqn5jjd6yz028c0c6blzrvpl0c7apx6xas7ll60136slrb";
+    release."3.3.0".hash = "sha256:0az4gkp5m8sq0p73dlh0r7ckkzhk7zkg5bndw01bdsy5ywj0vilp";
+    releaseRev = v: "iris-${v}";
 
-  propagatedBuildInputs = [
-    stdlib
-    stdpp
-  ];
+    propagatedBuildInputs = [ stdpp ];
 
-  preBuild = ''
-    if [[ -f coq-lint.sh ]]
-    then patchShebangs coq-lint.sh
-    fi
-  '';
+    preBuild = ''
+      if [[ -f coq-lint.sh ]]
+      then patchShebangs coq-lint.sh
+      fi
+    '';
 
-  meta = {
-    description = "Rocq development of the Iris Project";
-    license = lib.licenses.bsd3;
-    maintainers = [
-      lib.maintainers.vbgl
-      lib.maintainers.ineol
-    ];
+    useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "4.4.0" v;
+
+    meta = {
+      description = "Rocq development of the Iris Project";
+      license = lib.licenses.bsd3;
+      maintainers = [
+        lib.maintainers.vbgl
+        lib.maintainers.ineol
+      ];
+    };
   };
-}
+in
+derivation
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 16eab0b593de..24868a76ba33 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -142,7 +142,7 @@ let
       hydra-battles = callPackage ../development/coq-modules/hydra-battles { };
       interval = callPackage ../development/coq-modules/interval { };
       InfSeqExt = callPackage ../development/coq-modules/InfSeqExt { };
-      iris = callPackage ../development/coq-modules/iris { };
+      iris = callPackage ../development/rocq-modules/iris { };
       iris-named-props = callPackage ../development/coq-modules/iris-named-props { };
       itauto = callPackage ../development/coq-modules/itauto { };
       ITree = callPackage ../development/coq-modules/ITree { };
