From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.k7: init at 0.9.0
Date: Wed, 04 Nov 2026 17:07:03 +0000
Message-ID: <583240.patch.665e47fe253a@nixpkgs.nixlore.dev>
In-Reply-To: <583240@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240/commits/665e47fe253a6ae6b8dc0a7d840cd07902b417d4
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/k7/default.nix | 81 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/k7/default.nix

diff --git a/pkgs/development/ocaml-modules/k7/default.nix b/pkgs/development/ocaml-modules/k7/default.nix
new file mode 100644
index 000000000000..a7b7ca2794a1
--- /dev/null
+++ b/pkgs/development/ocaml-modules/k7/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  fetchzip,
+  buildDunePackage,
+  cmdliner,
+  dune-build-info,
+  odoc,
+  bytesrw,
+  cstruct,
+  eio,
+  eio_main,
+  fmt,
+  jsont,
+  matrix,
+  mtime,
+  re,
+  alcobar,
+  alcotest,
+  logs,
+  markup,
+  mdx,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "k7";
+  version = "0.9.0";
+
+  src = fetchzip {
+    url = "https://github.com/samoht/ocaml-k7/releases/download/${finalAttrs.version}/k7-${finalAttrs.version}.tbz";
+    hash = "sha256-XBbRQxdsgtrLyseGf8TE4A9WCl5OWF4qt3tW+almgU0=";
+  };
+
+  minimalOCamlVersion = "5.4";
+
+  nativeBuildInputs = [
+    odoc
+  ];
+
+  buildInputs = [
+    dune-build-info
+  ];
+
+  propagatedBuildInputs = [
+    bytesrw
+    cmdliner
+    cstruct
+    eio
+    eio_main
+    fmt
+    (jsont.override { withBytesrw = true; })
+    matrix
+    mtime
+    re
+  ];
+
+  nativeCheckInputs = [
+    (mdx.override { inherit logs; }).bin
+  ];
+
+  checkInputs = [
+    alcobar
+    alcotest
+    markup
+    (mdx.override { inherit logs; })
+  ];
+
+  # FHS in tests + timeouts
+  doCheck = false;
+
+  meta = {
+    description = "Record terminal sessions and draw them as animated SVG images";
+    license = lib.licenses.isc;
+    homepage = "https://github.com/samoht/ocaml-k7";
+    changelog = "https://raw.githubusercontent.com/samoht/ocaml-k7/refs/tags/${finalAttrs.version}/CHANGES.md";
+    mainProgram = "k7";
+    maintainers = with lib.maintainers; [
+      toastal
+    ];
+    platforms = lib.filter (p: !lib.hasInfix "windows" p) lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3a070d161f9b..e0f455ee0efd 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1064,6 +1064,8 @@ let
 
         ### K ###
 
+        k7 = callPackage ../development/ocaml-modules/k7 { };
+
         kafka = callPackage ../development/ocaml-modules/kafka { };
 
         kafka_lwt = callPackage ../development/ocaml-modules/kafka/lwt.nix {
