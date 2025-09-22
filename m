From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] ocamlPackages.raven-nx-datasets: init at 1.0.0_alpha2
Date: Mon, 22 Sep 2025 11:47:08 +0000
Message-ID: <445206.patch.4fb06d9e5977@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/4fb06d9e59776f7c2634ec36d7ee5f80d83c529a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/raven/nx-datasets.nix       | 34 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/nx-datasets.nix

diff --git a/pkgs/development/ocaml-modules/raven/nx-datasets.nix b/pkgs/development/ocaml-modules/raven/nx-datasets.nix
new file mode 100644
index 000000000000..2383818c34c0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/nx-datasets.nix
@@ -0,0 +1,34 @@
+{
+  buildDunePackage,
+  alcotest,
+  csv,
+  ocurl,
+  raven,
+  raven-nx,
+}:
+
+buildDunePackage {
+  pname = "nx-datasets";
+
+  inherit (raven) version src postUnpack;
+
+  propagatedBuildInputs = [
+    csv
+    ocurl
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
+    description = "Common datasets for machine learning";
+    longDescription = ''
+      A collection of common datasets for machine learning tasks, including image classification, regression, and more.
+      This package provides easy access to popular datasets in a format compatible with Nx.
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index c8e59e98bf65..848a669d7434 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1821,6 +1821,8 @@ let
 
         raven-nx = callPackage ../development/ocaml-modules/raven/nx.nix { };
 
+        raven-nx-datasets = callPackage ../development/ocaml-modules/raven/nx-datasets.nix { };
+
         raven-saga = callPackage ../development/ocaml-modules/raven/saga.nix { };
 
         raylib = callPackage ../development/ocaml-modules/raylib { };
