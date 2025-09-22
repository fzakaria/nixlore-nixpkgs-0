From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] ocamlPackages.raven-nx: init at 1.0.0_alpha2
Date: Mon, 22 Sep 2025 11:47:05 +0000
Message-ID: <445206.patch.0d2ead2b7a5e@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/0d2ead2b7a5ea31fc6194b255449db4820a8a155
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/raven/nx.nix | 56 +++++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix           |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/nx.nix

diff --git a/pkgs/development/ocaml-modules/raven/nx.nix b/pkgs/development/ocaml-modules/raven/nx.nix
new file mode 100644
index 000000000000..4c487802a856
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/nx.nix
@@ -0,0 +1,56 @@
+{
+  buildDunePackage,
+  alcotest,
+  camlzip,
+  ctypes,
+  ctypes-foreign,
+  dune-configurator,
+  integers,
+  mdx,
+  openblas,
+  pkg-config,
+  raven,
+  stdlib-shims,
+}:
+
+buildDunePackage {
+  pname = "nx";
+
+  inherit (raven) version src postUnpack;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dune-configurator
+  ];
+
+  propagatedBuildInputs = [
+    camlzip
+    ctypes
+    ctypes-foreign
+    integers
+    mdx
+    openblas.dev
+    stdlib-shims
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    mdx.bin
+  ];
+
+  checkInputs = [
+    alcotest
+  ];
+
+  meta = raven.meta // {
+    description = "High-performance N-dimensional array library for OCaml";
+    longDescription = ''
+      Nx is the core component of the Raven ecosystem providing efficient numerical computation with multi-device support.
+      It offers NumPy-like functionality with the benefits of OCaml's type system.
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index faff5034c701..2ce3bf4061ec 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1817,6 +1817,8 @@ let
 
         raven = callPackage ../development/ocaml-modules/raven { };
 
+        raven-nx = callPackage ../development/ocaml-modules/raven/nx.nix { };
+
         raylib = callPackage ../development/ocaml-modules/raylib { };
 
         raygui = callPackage ../development/ocaml-modules/raylib/raygui.nix { };
