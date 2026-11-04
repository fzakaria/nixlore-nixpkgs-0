From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.{matrix,mosaic,toffee}: init at 0.1.0
Date: Wed, 04 Nov 2026 17:07:02 +0000
Message-ID: <583240.patch.c0211631504d@nixpkgs.nixlore.dev>
In-Reply-To: <583240@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240/commits/c0211631504dd5d0295c9da46464ee3bb07c1c88
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A mono repo. 0.2.0 literally dropped minutes ago & downstream projects
aren’t reading for this breaking change

Assisted-by: Pulse Alpha
---
 .../ocaml-modules/mosaic/default.nix          | 53 +++++++++++++++++++
 .../ocaml-modules/mosaic/matrix.nix           | 24 +++++++++
 .../ocaml-modules/mosaic/toffee.nix           | 24 +++++++++
 pkgs/top-level/ocaml-packages.nix             |  6 +++
 4 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mosaic/default.nix
 create mode 100644 pkgs/development/ocaml-modules/mosaic/matrix.nix
 create mode 100644 pkgs/development/ocaml-modules/mosaic/toffee.nix

diff --git a/pkgs/development/ocaml-modules/mosaic/default.nix b/pkgs/development/ocaml-modules/mosaic/default.nix
new file mode 100644
index 000000000000..0fe2ab30a7ed
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mosaic/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchzip,
+  buildDunePackage,
+  ocaml,
+  odoc,
+  matrix,
+  toffee,
+  cmarkit,
+  windtrap,
+  ppx_windtrap,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "mosaic";
+  # 0.2.0 too fresh/breaking for downstream deps (k7 & console pin matrix < 0.2.0)
+  version = "0.1.0";
+
+  src = fetchzip {
+    url = "https://github.com/invariant-hq/mosaic/releases/download/${finalAttrs.version}/mosaic-${finalAttrs.version}.tbz";
+    hash = "sha256-GzCpU24w9QNiBEa9nAtLcqDxfY75XxfoSE5LLYvUCvA=";
+  };
+
+  minimalOCamlVersion = "5.4";
+
+  nativeBuildInputs = [
+    odoc
+  ];
+
+  propagatedBuildInputs = [
+    matrix
+    toffee
+    cmarkit
+  ];
+
+  checkInputs = [
+    windtrap
+    ppx_windtrap
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Terminal UI framework for OCaml with The Elm Architecture";
+    license = lib.licenses.isc;
+    homepage = "https://github.com/invariant-hq/mosaic";
+    changelog = "https://raw.githubusercontent.com/invariant-hq/mosaic/refs/tags/${finalAttrs.version}/CHANGES.md";
+    maintainers = with lib.maintainers; [
+      toastal
+    ];
+    platforms = lib.filter (p: (lib.systems.elaborate p).parsed.cpu.bits >= 64) ocaml.meta.platforms;
+  };
+})
diff --git a/pkgs/development/ocaml-modules/mosaic/matrix.nix b/pkgs/development/ocaml-modules/mosaic/matrix.nix
new file mode 100644
index 000000000000..98c58be58c54
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mosaic/matrix.nix
@@ -0,0 +1,24 @@
+{
+  buildDunePackage,
+  mosaic,
+  windtrap,
+  ppx_windtrap,
+}:
+
+buildDunePackage {
+  pname = "matrix";
+  inherit (mosaic) version src;
+
+  minimalOCamlVersion = "5.4";
+
+  checkInputs = [
+    windtrap
+    ppx_windtrap
+  ];
+
+  doCheck = true;
+
+  meta = mosaic.meta // {
+    description = "Fast, modern terminal toolkit for OCaml";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/mosaic/toffee.nix b/pkgs/development/ocaml-modules/mosaic/toffee.nix
new file mode 100644
index 000000000000..061510214b48
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mosaic/toffee.nix
@@ -0,0 +1,24 @@
+{
+  buildDunePackage,
+  mosaic,
+  windtrap,
+  ppx_windtrap,
+}:
+
+buildDunePackage {
+  pname = "toffee";
+  inherit (mosaic) version src;
+
+  minimalOCamlVersion = "5.1";
+
+  checkInputs = [
+    windtrap
+    ppx_windtrap
+  ];
+
+  doCheck = true;
+
+  meta = mosaic.meta // {
+    description = "CSS layout engine for OCaml (Flexbox, Grid, Block)";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index cb4d84d99126..3a070d161f9b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1232,6 +1232,8 @@ let
 
         markup = callPackage ../development/ocaml-modules/markup { };
 
+        matrix = callPackage ../development/ocaml-modules/mosaic/matrix.nix { };
+
         mccs = callPackage ../development/ocaml-modules/mccs { };
 
         mdx = callPackage ../development/ocaml-modules/mdx {
@@ -1417,6 +1419,8 @@ let
           };
         };
 
+        mosaic = callPackage ../development/ocaml-modules/mosaic { };
+
         mparser = callPackage ../development/ocaml-modules/mparser { };
 
         mparser-pcre = callPackage ../development/ocaml-modules/mparser/pcre.nix { };
@@ -2191,6 +2195,8 @@ let
 
         tls-mirage = callPackage ../development/ocaml-modules/tls/mirage.nix { };
 
+        toffee = callPackage ../development/ocaml-modules/mosaic/toffee.nix { };
+
         toml = callPackage ../development/ocaml-modules/toml { };
 
         top-closure = callPackage ../development/ocaml-modules/top-closure { };
