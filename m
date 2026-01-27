From: "eureka-cpu" <github.eureka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Tue, 27 Jan 2026 15:49:35 +0000
Message-ID: <484414.patch.747ef1389111@nixpkgs.nixlore.dev>
In-Reply-To: <484414@nixpkgs.nixlore.dev>
References: <484414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484414/commits/747ef13891119dd19b38726905d4b484e637360e
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cmdliner/1_0.nix            | 37 -----------
 .../ocaml-modules/cmdliner/1_1.nix            | 37 -----------
 .../ocaml-modules/cmdliner/default.nix        | 63 +++++++++++++++++++
 .../ocaml-modules/ocamlformat/generic.nix     |  4 +-
 pkgs/top-level/ocaml-packages.nix             | 10 +--
 5 files changed, 70 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/cmdliner/1_0.nix
 delete mode 100644 pkgs/development/ocaml-modules/cmdliner/1_1.nix
 create mode 100644 pkgs/development/ocaml-modules/cmdliner/default.nix

diff --git a/pkgs/development/ocaml-modules/cmdliner/1_0.nix b/pkgs/development/ocaml-modules/cmdliner/1_0.nix
deleted file mode 100644
index 772e688a9981..000000000000
--- a/pkgs/development/ocaml-modules/cmdliner/1_0.nix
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
-  version = "1.0.4";
-
-  src = fetchurl {
-    url = "https://erratique.ch/software/${pname}/releases/${pname}-${version}.tbz";
-    sha256 = "1h04q0zkasd0mw64ggh4y58lgzkhg6yhzy60lab8k8zq9ba96ajw";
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
-    broken = !(lib.versionAtLeast ocaml.version "4.03");
-  };
-}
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
diff --git a/pkgs/development/ocaml-modules/cmdliner/default.nix b/pkgs/development/ocaml-modules/cmdliner/default.nix
new file mode 100644
index 000000000000..52f603026e51
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cmdliner/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocaml,
+  version ?
+    # The 2.1.0 release is compatible with OCaml >= 4.08. To avoid breaking packages, the requirement is set to the latest release.
+    # In general, it's better to specify versions explicitly to avoid breaking packages, ie. use ocamlPackages.cmdliner_X_X.
+    if lib.versionAtLeast ocaml.version "5.4.0" then
+      "2.1.0"
+    else if lib.versionAtLeast ocaml.version "4.08" then
+      "1.3.0"
+    else if lib.versionAtLeast ocaml.version "4.03" then
+      "1.0.4"
+    else
+      null,
+}:
+
+let
+  release = {
+    "2.1.0" = {
+      sha256 = "1s9lhkzrblaf1rk0b9lg95622p0jv4qmmby8xg8jzma3rlacc548";
+      minimalOCamlVersion = "4.08";
+    };
+    "1.3.0" = {
+      sha256 = "1fwc2rj6xfyihhkx4cn7zs227a74rardl262m2kzch5lfgsq10cf";
+      minimalOCamlVersion = "4.08";
+    };
+    "1.0.4" = {
+      sha256 = "1h04q0zkasd0mw64ggh4y58lgzkhg6yhzy60lab8k8zq9ba96ajw";
+      minimalOCamlVersion = "4.03";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit version;
+  pname = "cmdliner";
+  src = fetchurl {
+    inherit (release.${finalAttrs.version}) sha256;
+    url = "https://erratique.ch/software/cmdliner/releases/cmdliner-${finalAttrs.version}.tbz";
+  };
+
+  nativeBuildInputs = [ ocaml ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+  installTargets = "install install-doc";
+  installFlags = [
+    "LIBDIR=$(out)/lib/ocaml/${ocaml.version}/site-lib/cmdliner"
+    "DOCDIR=$(out)/share/doc/cmdliner"
+  ];
+  postInstall = ''
+    mv $out/lib/ocaml/${ocaml.version}/site-lib/cmdliner/{opam,cmdliner.opam}
+  '';
+
+  meta = {
+    homepage = "https://erratique.ch/software/cmdliner";
+    description = "OCaml module for the declarative definition of command line interfaces";
+    license = lib.licenses.isc;
+    inherit (ocaml.meta) platforms;
+    maintainers = with lib.maintainers; [ vbgl ];
+    broken = !(lib.versionAtLeast ocaml.version release.${finalAttrs.version}.minimalOCamlVersion);
+  };
+})
diff --git a/pkgs/development/ocaml-modules/ocamlformat/generic.nix b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
index d4f2f3336fe8..16aaaf5593fb 100644
--- a/pkgs/development/ocaml-modules/ocamlformat/generic.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
@@ -6,7 +6,7 @@
   base,
   camlp-streams,
   cmdliner_1_0,
-  cmdliner_1_1,
+  cmdliner_1_3,
   csexp,
   dune-build-info,
   either,
@@ -65,7 +65,7 @@ rec {
         "0.9.0";
   };
 
-  cmdliner_v = if lib.versionAtLeast version "0.21.0" then cmdliner_1_1 else cmdliner_1_0;
+  cmdliner_v = if lib.versionAtLeast version "0.21.0" then cmdliner_1_3 else cmdliner_1_0;
 
   library_deps = [
     base
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 93228129e5f2..d9fb18c280ae 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -244,13 +244,13 @@ let
 
         cmarkit = callPackage ../development/ocaml-modules/cmarkit { };
 
-        # The 1.1.0 release broke a lot of packages and is not compatible with
-        # OCaml < 4.08.
-        cmdliner = if lib.versionAtLeast ocaml.version "4.08" then cmdliner_1_1 else cmdliner_1_0;
+        cmdliner = callPackage ../development/ocaml-modules/cmdliner { };
 
-        cmdliner_1_0 = callPackage ../development/ocaml-modules/cmdliner/1_0.nix { };
+        cmdliner_1_0 = cmdliner.override { version = "1.0.4"; };
 
-        cmdliner_1_1 = callPackage ../development/ocaml-modules/cmdliner/1_1.nix { };
+        cmdliner_1_3 = cmdliner.override { version = "1.3.0"; };
+
+        cmdliner_2_1 = cmdliner.override { version = "2.1.0"; };
 
         cohttp = callPackage ../development/ocaml-modules/cohttp { };
 
