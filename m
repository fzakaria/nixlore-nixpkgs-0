From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] rocqPackages.iris: init at 4.5.0
Date: Wed, 11 Mar 2026 10:08:05 +0000
Message-ID: <498793.patch.18f99b11614c@nixpkgs.nixlore.dev>
In-Reply-To: <498793@nixpkgs.nixlore.dev>
References: <498793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498793/commits/18f99b11614c6f0e5d1e70d6af91ad527963fa24
X-GitHub-Login: ProHaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/iris/default.nix | 96 ++++++++++---------
 .../development/coq-modules/stdpp/default.nix |  2 +-
 .../development/rocq-modules/iris/default.nix | 45 +++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 4 files changed, 100 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/iris/default.nix

diff --git a/pkgs/development/coq-modules/iris/default.nix b/pkgs/development/coq-modules/iris/default.nix
index ffc695ed50a3..5ccc0f16a24a 100644
--- a/pkgs/development/coq-modules/iris/default.nix
+++ b/pkgs/development/coq-modules/iris/default.nix
@@ -6,50 +6,60 @@
   version ? null,
 }:
 
-mkCoqDerivation {
-  pname = "iris";
-  domain = "gitlab.mpi-sws.org";
-  owner = "iris";
-  inherit version;
-  defaultVersion =
-    let
-      case = case: out: { inherit case out; };
-    in
-    with lib.versions;
-    lib.switch coq.coq-version [
-      (case (range "8.19" "9.1") "4.4.0")
-      (case (range "8.18" "8.19") "4.2.0")
-      (case (range "8.16" "8.18") "4.1.0")
-      (case (range "8.13" "8.17") "4.0.0")
-      (case (range "8.12" "8.14") "3.5.0")
-      (case (range "8.11" "8.13") "3.4.0")
-      (case (range "8.9" "8.10") "3.3.0")
-    ] null;
-  release."4.4.0".sha256 = "sha256-zpuaIdH2ScOuZB0Vt1TEHAbsmcT1DyoDsJpftT1M7qw=";
-  release."4.3.0".sha256 = "sha256-3qhjiFI+A3I3fD8rFfJL5Hek77wScfn/FNNbDyGqA1k=";
-  release."4.2.0".sha256 = "sha256-HuiHIe+5letgr1NN1biZZFq0qlWUbFmoVI7Q91+UIfM=";
-  release."4.1.0".sha256 = "sha256-nTZUeZOXiH7HsfGbMKDE7vGrNVCkbMaWxdMWUcTUNlo=";
-  release."4.0.0".sha256 = "sha256-Jc9TmgGvkiDaz9IOoExyeryU1E+Q37GN24NIM397/Gg=";
-  release."3.6.0".sha256 = "sha256:02vbq597fjxd5znzxdb54wfp36412wz2d4yash4q8yddgl1kakmj";
-  release."3.5.0".sha256 = "0hh14m0anfcv65rxm982ps2vp95vk9fwrpv4br8bxd9vz0091d70";
-  release."3.4.0".sha256 = "0vdc2mdqn5jjd6yz028c0c6blzrvpl0c7apx6xas7ll60136slrb";
-  release."3.3.0".sha256 = "0az4gkp5m8sq0p73dlh0r7ckkzhk7zkg5bndw01bdsy5ywj0vilp";
-  releaseRev = v: "iris-${v}";
+let
+  derivation = mkCoqDerivation {
+    pname = "iris";
+    domain = "gitlab.mpi-sws.org";
+    owner = "iris";
+    inherit version;
+    defaultVersion =
+      let
+        case = case: out: { inherit case out; };
+      in
+      with lib.versions;
+      lib.switch coq.coq-version [
+        (case (range "8.19" "9.1") "4.4.0")
+        (case (range "8.18" "8.19") "4.2.0")
+        (case (range "8.16" "8.18") "4.1.0")
+        (case (range "8.13" "8.17") "4.0.0")
+        (case (range "8.12" "8.14") "3.5.0")
+        (case (range "8.11" "8.13") "3.4.0")
+        (case (range "8.9" "8.10") "3.3.0")
+      ] null;
+    release."4.4.0".sha256 = "sha256-zpuaIdH2ScOuZB0Vt1TEHAbsmcT1DyoDsJpftT1M7qw=";
+    release."4.3.0".sha256 = "sha256-3qhjiFI+A3I3fD8rFfJL5Hek77wScfn/FNNbDyGqA1k=";
+    release."4.2.0".sha256 = "sha256-HuiHIe+5letgr1NN1biZZFq0qlWUbFmoVI7Q91+UIfM=";
+    release."4.1.0".sha256 = "sha256-nTZUeZOXiH7HsfGbMKDE7vGrNVCkbMaWxdMWUcTUNlo=";
+    release."4.0.0".sha256 = "sha256-Jc9TmgGvkiDaz9IOoExyeryU1E+Q37GN24NIM397/Gg=";
+    release."3.6.0".sha256 = "sha256:02vbq597fjxd5znzxdb54wfp36412wz2d4yash4q8yddgl1kakmj";
+    release."3.5.0".sha256 = "0hh14m0anfcv65rxm982ps2vp95vk9fwrpv4br8bxd9vz0091d70";
+    release."3.4.0".sha256 = "0vdc2mdqn5jjd6yz028c0c6blzrvpl0c7apx6xas7ll60136slrb";
+    release."3.3.0".sha256 = "0az4gkp5m8sq0p73dlh0r7ckkzhk7zkg5bndw01bdsy5ywj0vilp";
+    releaseRev = v: "iris-${v}";
 
-  propagatedBuildInputs = [ stdpp ];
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
-    description = "Coq development of the Iris Project";
-    license = lib.licenses.bsd3;
-    maintainers = [
-      lib.maintainers.vbgl
-      lib.maintainers.ineol
-    ];
+    meta = {
+      description = "Coq development of the Iris Project";
+      license = lib.licenses.bsd3;
+      maintainers = [
+        lib.maintainers.vbgl
+        lib.maintainers.ineol
+      ];
+    };
   };
-}
+in
+# this is just a wrapper for rocqPackages.iris for Rocq >= 9.0
+if coq.rocqPackages ? iris then
+  coq.rocqPackages.iris.override {
+    inherit version stdpp;
+    inherit (coq.rocqPackages) rocq-core;
+  }
+else
+  derivation
diff --git a/pkgs/development/coq-modules/stdpp/default.nix b/pkgs/development/coq-modules/stdpp/default.nix
index 65b21fd1cf50..c26e06a24d58 100644
--- a/pkgs/development/coq-modules/stdpp/default.nix
+++ b/pkgs/development/coq-modules/stdpp/default.nix
@@ -58,7 +58,7 @@ in
 # this is just a wrapper for rocqPackages.stdpp for Rocq >= 9.0
 if coq.rocqPackages ? stdpp then
   coq.rocqPackages.stdpp.override {
-    inherit version;
+    inherit version stdlib;
     inherit (coq.rocqPackages) rocq-core;
   }
 else
diff --git a/pkgs/development/rocq-modules/iris/default.nix b/pkgs/development/rocq-modules/iris/default.nix
new file mode 100644
index 000000000000..a3a2ebde58d0
--- /dev/null
+++ b/pkgs/development/rocq-modules/iris/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  mkRocqDerivation,
+  stdlib,
+  rocq-core,
+  stdpp,
+  version ? null,
+}:
+
+mkRocqDerivation {
+  pname = "iris";
+  domain = "gitlab.mpi-sws.org";
+  owner = "iris";
+  inherit version;
+  defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
+    with lib.versions;
+    lib.switch rocq-core.rocq-version [
+      (case (range "9.0" "9.2") "4.5.0")
+    ] null;
+  release."4.5.0".sha256 = "sha256-oGqo+W1prLtAwRwo2U15VGhmrkDIPPE6uMbNrTa8iAQ=";
+  releaseRev = v: "iris-${v}";
+
+  propagatedBuildInputs = [
+    stdlib
+    stdpp
+  ];
+
+  preBuild = ''
+    if [[ -f coq-lint.sh ]]
+    then patchShebangs coq-lint.sh
+    fi
+  '';
+
+  meta = {
+    description = "Rocq development of the Iris Project";
+    license = lib.licenses.bsd3;
+    maintainers = [
+      lib.maintainers.vbgl
+      lib.maintainers.ineol
+    ];
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 5046cfe9b645..537b40cb1bc8 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -38,6 +38,7 @@ let
 
       bignums = callPackage ../development/rocq-modules/bignums { };
       hierarchy-builder = callPackage ../development/rocq-modules/hierarchy-builder { };
+      iris = callPackage ../development/rocq-modules/iris { };
       mathcomp = callPackage ../development/rocq-modules/mathcomp { };
       mathcomp-boot = self.mathcomp.boot;
       mathcomp-order = self.mathcomp.order;
