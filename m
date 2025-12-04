From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.goblint-cil: init at 2.0.6
Date: Thu, 04 Dec 2025 18:21:30 +0000
Message-ID: <467888.patch.e483af7c9330@nixpkgs.nixlore.dev>
In-Reply-To: <467888@nixpkgs.nixlore.dev>
References: <467888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467888/commits/e483af7c9330c9c04df659e14fd20558f5817f81
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/goblint-cil/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/goblint-cil/default.nix

diff --git a/pkgs/development/ocaml-modules/goblint-cil/default.nix b/pkgs/development/ocaml-modules/goblint-cil/default.nix
new file mode 100644
index 000000000000..311095c3497b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/goblint-cil/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  cppo,
+  dune-configurator,
+  findlib,
+  perl,
+  ppx_deriving_yojson,
+  zarith,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "goblint-cil";
+  version = "2.0.6";
+
+  src = fetchFromGitHub {
+    owner = "goblint";
+    repo = "cil";
+    tag = finalAttrs.version;
+    hash = "sha256-EA/ajGwDkRDXlKpDBL1EVBJqmFoLhh/MP8sZEBmyK1Q=";
+  };
+
+  buildInputs = [
+    dune-configurator
+  ];
+
+  nativeBuildInputs = [
+    cppo
+  ];
+
+  propagatedBuildInputs = [
+    findlib
+    perl
+    ppx_deriving_yojson
+    zarith
+  ];
+
+  meta = {
+    description = "A front-end for the C programming language that facilitates program analysis and transformation";
+    homepage = "https://github.com/goblint/cil";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ redianthus ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f109780364a2..8bc4c2a66737 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -719,6 +719,8 @@ let
           inherit (pkgs) gnuplot;
         };
 
+        goblint-cil = callPackage ../development/ocaml-modules/goblint-cil { };
+
         graphics =
           if lib.versionOlder "4.09" ocaml.version then
             callPackage ../development/ocaml-modules/graphics { }
