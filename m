From: "eureka-cpu" <github.eureka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/38] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Tue, 27 Jan 2026 15:20:33 +0000
Message-ID: <484408.patch.2c6f4ad36304@nixpkgs.nixlore.dev>
In-Reply-To: <484408@nixpkgs.nixlore.dev>
References: <484408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484408/commits/2c6f4ad36304c0f1bfb4e663a12206b3eef6c478
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cmdliner/1_0.nix            | 11 +++--
 .../ocaml-modules/cmdliner/1_1.nix            | 37 ----------------
 .../ocaml-modules/cmdliner/2_1.nix            | 42 +++++++++++++++++++
 .../ocaml-modules/ocamlformat/generic.nix     |  4 +-
 pkgs/top-level/ocaml-packages.nix             |  7 ++--
 5 files changed, 55 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/cmdliner/1_1.nix
 create mode 100644 pkgs/development/ocaml-modules/cmdliner/2_1.nix

diff --git a/pkgs/development/ocaml-modules/cmdliner/1_0.nix b/pkgs/development/ocaml-modules/cmdliner/1_0.nix
index 772e688a9981..1d406d78f284 100644
--- a/pkgs/development/ocaml-modules/cmdliner/1_0.nix
+++ b/pkgs/development/ocaml-modules/cmdliner/1_0.nix
@@ -5,14 +5,16 @@
   ocaml,
 }:
 
-stdenv.mkDerivation rec {
+let
   pname = "cmdliner";
   version = "1.0.4";
-
   src = fetchurl {
     url = "https://erratique.ch/software/${pname}/releases/${pname}-${version}.tbz";
     sha256 = "1h04q0zkasd0mw64ggh4y58lgzkhg6yhzy60lab8k8zq9ba96ajw";
   };
+in
+stdenv.mkDerivation {
+  inherit pname version src;
 
   nativeBuildInputs = [ ocaml ];
 
@@ -31,7 +33,10 @@ stdenv.mkDerivation rec {
     description = "OCaml module for the declarative definition of command line interfaces";
     license = lib.licenses.isc;
     inherit (ocaml.meta) platforms;
-    maintainers = [ lib.maintainers.vbgl ];
+    maintainers = with lib.maintainers; [
+      vbgl
+      eureka-cpu
+    ];
     broken = !(lib.versionAtLeast ocaml.version "4.03");
   };
 }
diff --git a/pkgs/development/ocaml-modules/cmdliner/1_1.nix b/pkgs/development/ocaml-modules/cmdliner/1_1.nix
deleted file mode 100644
index cf03c32d7e8b..000000000000
--- a/pkgs/development/ocaml-modules/cmdliner/1_1.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ocaml,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cmdliner";
-  version = "1.3.0";
-
-  src = fetchurl {
-    url = "https://erratique.ch/software/${pname}/releases/${pname}-${version}.tbz";
-    sha256 = "sha256-joGA9XO0QPanqMII2rLK5KgjhP7HMtInhNG7bmQWjLs=";
-  };
-
-  nativeBuildInputs = [ ocaml ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-  installTargets = "install install-doc";
-  installFlags = [
-    "LIBDIR=$(out)/lib/ocaml/${ocaml.version}/site-lib/${pname}"
-    "DOCDIR=$(out)/share/doc/${pname}"
-  ];
-  postInstall = ''
-    mv $out/lib/ocaml/${ocaml.version}/site-lib/${pname}/{opam,${pname}.opam}
-  '';
-
-  meta = {
-    homepage = "https://erratique.ch/software/cmdliner";
-    description = "OCaml module for the declarative definition of command line interfaces";
-    license = lib.licenses.isc;
-    inherit (ocaml.meta) platforms;
-    maintainers = [ lib.maintainers.vbgl ];
-    broken = !(lib.versionAtLeast ocaml.version "4.08");
-  };
-}
diff --git a/pkgs/development/ocaml-modules/cmdliner/2_1.nix b/pkgs/development/ocaml-modules/cmdliner/2_1.nix
new file mode 100644
index 000000000000..1465f72743fa
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cmdliner/2_1.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocaml,
+}:
+
+let
+  pname = "cmdliner";
+  version = "2.1.0";
+  src = fetchurl {
+    url = "https://erratique.ch/software/${pname}/releases/${pname}-${version}.tbz";
+    sha256 = "1s9lhkzrblaf1rk0b9lg95622p0jv4qmmby8xg8jzma3rlacc548";
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [ ocaml ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+  installTargets = "install install-doc";
+  installFlags = [
+    "LIBDIR=$(out)/lib/ocaml/${ocaml.version}/site-lib/${pname}"
+    "DOCDIR=$(out)/share/doc/${pname}"
+  ];
+  postInstall = ''
+    mv $out/lib/ocaml/${ocaml.version}/site-lib/${pname}/{opam,${pname}.opam}
+  '';
+
+  meta = {
+    homepage = "https://erratique.ch/software/cmdliner";
+    description = "OCaml module for the declarative definition of command line interfaces";
+    license = lib.licenses.isc;
+    inherit (ocaml.meta) platforms;
+    maintainers = with lib.maintainers; [
+      vbgl
+      eureka-cpu
+    ];
+    broken = !(lib.versionAtLeast ocaml.version "4.08");
+  };
+}
diff --git a/pkgs/development/ocaml-modules/ocamlformat/generic.nix b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
index d4f2f3336fe8..1d489cf05514 100644
--- a/pkgs/development/ocaml-modules/ocamlformat/generic.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
@@ -6,7 +6,7 @@
   base,
   camlp-streams,
   cmdliner_1_0,
-  cmdliner_1_1,
+  cmdliner_2_1,
   csexp,
   dune-build-info,
   either,
@@ -65,7 +65,7 @@ rec {
         "0.9.0";
   };
 
-  cmdliner_v = if lib.versionAtLeast version "0.21.0" then cmdliner_1_1 else cmdliner_1_0;
+  cmdliner_v = if lib.versionAtLeast version "0.21.0" then cmdliner_2_1 else cmdliner_1_0;
 
   library_deps = [
     base
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 93228129e5f2..d101c52dcf2d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -244,13 +244,12 @@ let
 
         cmarkit = callPackage ../development/ocaml-modules/cmarkit { };
 
-        # The 1.1.0 release broke a lot of packages and is not compatible with
-        # OCaml < 4.08.
-        cmdliner = if lib.versionAtLeast ocaml.version "4.08" then cmdliner_1_1 else cmdliner_1_0;
+        # The 1.1.0 release broke a lot of packages and is not compatible with OCaml < 4.08.
+        cmdliner = if lib.versionAtLeast ocaml.version "4.08" then cmdliner_2_1 else cmdliner_1_0;
 
         cmdliner_1_0 = callPackage ../development/ocaml-modules/cmdliner/1_0.nix { };
 
-        cmdliner_1_1 = callPackage ../development/ocaml-modules/cmdliner/1_1.nix { };
+        cmdliner_2_1 = callPackage ../development/ocaml-modules/cmdliner/2_1.nix { };
 
         cohttp = callPackage ../development/ocaml-modules/cohttp { };
 
