From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.{console,console-eio}: init at 0.9.0
Date: Wed, 04 Nov 2026 17:07:04 +0000
Message-ID: <583240.patch.d0fc6f28c1cb@nixpkgs.nixlore.dev>
In-Reply-To: <583240@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240/commits/d0fc6f28c1cbd357bcf55b778a37017c7b627251
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/console/default.nix         | 72 +++++++++++++++++++
 .../development/ocaml-modules/console/eio.nix | 66 +++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++
 3 files changed, 142 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/console/default.nix
 create mode 100644 pkgs/development/ocaml-modules/console/eio.nix

diff --git a/pkgs/development/ocaml-modules/console/default.nix b/pkgs/development/ocaml-modules/console/default.nix
new file mode 100644
index 000000000000..e97d4a47403a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/console/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchzip,
+  buildDunePackage,
+  odoc,
+  bytesrw,
+  fmt,
+  jsont,
+  uucp,
+  uuseg,
+  alcobar,
+  alcotest,
+  astring,
+  cmdliner,
+  k7,
+  logs,
+  matrix,
+  mdx,
+  re,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "console";
+  version = "0.9.0";
+
+  src = fetchzip {
+    url = "https://github.com/samoht/ocaml-console/releases/download/${finalAttrs.version}/console-${finalAttrs.version}.tbz";
+    hash = "sha256-6gABaGs48TAXGMSsipeT1/o1sHYq0v0GLnSgPMbFgQM=";
+  };
+
+  minimalOCamlVersion = "5.4";
+
+  nativeBuildInputs = [
+    odoc
+  ];
+
+  propagatedBuildInputs = [
+    bytesrw
+    fmt
+    (jsont.override { withBytesrw = true; })
+    uucp
+    uuseg
+  ];
+
+  nativeCheckInputs = [
+    k7
+    (mdx.override { inherit logs; }).bin
+  ];
+
+  checkInputs = [
+    alcobar
+    alcotest
+    astring
+    cmdliner
+    matrix
+    (mdx.override { inherit logs; })
+    re
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Colours, tables, trees and progress rows for OCaml command-line tools";
+    license = lib.licenses.isc;
+    homepage = "https://github.com/samoht/ocaml-console";
+    changelog = "https://raw.githubusercontent.com/samoht/ocaml-console/refs/tags/${finalAttrs.version}/CHANGES.md";
+    maintainers = with lib.maintainers; [
+      marijanp
+      toastal
+    ];
+  };
+})
diff --git a/pkgs/development/ocaml-modules/console/eio.nix b/pkgs/development/ocaml-modules/console/eio.nix
new file mode 100644
index 000000000000..29e7cb5fe45b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/console/eio.nix
@@ -0,0 +1,66 @@
+{
+  buildDunePackage,
+  console,
+  eio,
+  mtime,
+  fmt,
+  logs,
+  odoc,
+  matrix,
+  cstruct,
+  eio_main,
+  jsont,
+  bytesrw,
+  alcobar,
+  alcotest,
+  astring,
+  cmdliner,
+  mdx,
+  k7,
+}:
+
+buildDunePackage {
+  pname = "console-eio";
+  inherit (console)
+    version
+    src
+    ;
+
+  minimalOCamlVersion = "5.4";
+
+  nativeBuildInputs = [
+    odoc
+  ];
+
+  propagatedBuildInputs = [
+    console
+    eio
+    fmt
+    mtime
+    logs
+  ];
+
+  nativeCheckInputs = [
+    k7
+    (mdx.override { inherit logs; }).bin
+  ];
+
+  checkInputs = [
+    alcobar
+    alcotest
+    astring
+    cmdliner
+    matrix
+    cstruct
+    eio_main
+    (jsont.override { withBytesrw = true; })
+    bytesrw
+    (mdx.override { inherit logs; })
+  ];
+
+  doCheck = true;
+
+  meta = console.meta // {
+    description = "Eio backend for console";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e0f455ee0efd..1e0a48041d8c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -346,6 +346,10 @@ let
 
         config-file = callPackage ../development/ocaml-modules/config-file { };
 
+        console = callPackage ../development/ocaml-modules/console { };
+
+        console-eio = callPackage ../development/ocaml-modules/console/eio.nix { };
+
         containers = callPackage ../development/ocaml-modules/containers { };
 
         containers-data = callPackage ../development/ocaml-modules/containers/data.nix { };
