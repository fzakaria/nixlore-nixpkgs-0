From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] ocamlPackages.raven-hugin: init at 1.0.0_alpha2
Date: Mon, 22 Sep 2025 11:47:07 +0000
Message-ID: <445206.patch.9f41c94640cb@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/9f41c94640cb8aab6084da4acd706dbe150f99a4
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/raven/hugin.nix | 46 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/hugin.nix

diff --git a/pkgs/development/ocaml-modules/raven/hugin.nix b/pkgs/development/ocaml-modules/raven/hugin.nix
new file mode 100644
index 000000000000..4585dba56d4b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/hugin.nix
@@ -0,0 +1,46 @@
+{
+  buildDunePackage,
+  SDL2,
+  alcotest,
+  base64,
+  cairo2,
+  dune-configurator,
+  pkg-config,
+  raven,
+  raven-nx,
+}:
+
+buildDunePackage {
+  pname = "hugin";
+
+  inherit (raven) version src postUnpack;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dune-configurator
+    SDL2
+  ];
+
+  propagatedBuildInputs = [
+    base64
+    cairo2
+    raven-nx
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest
+  ];
+
+  meta = raven.meta // {
+    description = "Visualization library for OCaml";
+    longDescription = ''
+      Hugin is a powerful visualization library for OCaml that produces publication-quality plots and charts.
+      It integrates with the Raven ecosystem to provide visualization of Nx data.
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 59ae17f7ebc7..c8e59e98bf65 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1817,6 +1817,8 @@ let
 
         raven = callPackage ../development/ocaml-modules/raven { };
 
+        raven-hugin = callPackage ../development/ocaml-modules/raven/hugin.nix { };
+
         raven-nx = callPackage ../development/ocaml-modules/raven/nx.nix { };
 
         raven-saga = callPackage ../development/ocaml-modules/raven/saga.nix { };
