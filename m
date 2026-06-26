From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ocamlPackages.flint: init at 0.4.2
Date: Fri, 26 Jun 2026 13:05:42 +0000
Message-ID: <535648.patch.a58682adecdc@nixpkgs.nixlore.dev>
In-Reply-To: <535648@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648/commits/a58682adecdc1d5fa2ddbb1d3275a76a1718ee12
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/flint/default.nix           | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/flint/default.nix

diff --git a/pkgs/development/ocaml-modules/flint/default.nix b/pkgs/development/ocaml-modules/flint/default.nix
new file mode 100644
index 000000000000..c7b56fb2ecf3
--- /dev/null
+++ b/pkgs/development/ocaml-modules/flint/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildDunePackage,
+  fetchzip,
+
+  flint-c,
+  zarith,
+  ctypes,
+  dune-configurator,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "flint";
+  version = "0.4.2";
+
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/bobot/ocaml-flint/releases/download/0.4.2/flint-0.4.2.tbz";
+    hash = "sha256-dZiznSROdHrQdqgxu8wXtBiQE0gCnHQjbQ+QDzCdygo=";
+  };
+
+  dontConfigure = true; # ./configure directory
+
+  propagatedBuildInputs = [
+    flint-c
+    zarith
+    ctypes
+    dune-configurator
+  ];
+
+  meta = {
+    description = "OCaml stubs for Flint2, Arb, Antic, Calcium";
+    homepage = "https://github.com/bobot/ocaml-flint";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ luc65r ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f6fe177857c2..70fe3fe6ede3 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -691,6 +691,10 @@ let
 
         flex = callPackage ../development/ocaml-modules/flex { };
 
+        flint = callPackage ../development/ocaml-modules/flint {
+          flint-c = pkgs.flint;
+        };
+
         fmt = callPackage ../development/ocaml-modules/fmt { };
 
         fontconfig = callPackage ../development/ocaml-modules/fontconfig {
