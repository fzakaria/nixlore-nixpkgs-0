From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] ocamlPackages.raven-talon: init at 1.0.0_alpha2
Date: Mon, 22 Sep 2025 11:47:10 +0000
Message-ID: <445206.patch.dac4e6a108cd@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/dac4e6a108cd14949ad447ad94188d0efaf4c16d
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/raven/talon.nix | 36 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/talon.nix

diff --git a/pkgs/development/ocaml-modules/raven/talon.nix b/pkgs/development/ocaml-modules/raven/talon.nix
new file mode 100644
index 000000000000..4facd4c69afe
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/talon.nix
@@ -0,0 +1,36 @@
+{
+  buildDunePackage,
+  alcotest,
+  csv,
+  raven,
+  raven-nx,
+  re,
+  yojson,
+}:
+
+buildDunePackage {
+  pname = "talon";
+
+  inherit (raven) version src postUnpack;
+
+  propagatedBuildInputs = [
+    csv
+    raven-nx
+    re
+    yojson
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest
+  ];
+
+  meta = raven.meta // {
+    description = "A dataframe library for OCaml";
+    longDescription = ''
+      Talon provides efficient tabular data manipulation with
+      heterogeneous column types, inspired by pandas and polars.
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5e5af9d4d9aa..034b528d54fc 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1827,6 +1827,8 @@ let
 
         raven-saga = callPackage ../development/ocaml-modules/raven/saga.nix { };
 
+        raven-talon = callPackage ../development/ocaml-modules/raven/talon.nix { };
+
         raylib = callPackage ../development/ocaml-modules/raylib { };
 
         raygui = callPackage ../development/ocaml-modules/raylib/raygui.nix { };
