From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] ocamlPackages.goblint-cil: init at 2.1.1
Date: Sun, 16 Aug 2026 07:19:53 +0000
Message-ID: <553241.patch.88de0c3bf459@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/88de0c3bf45970f8d9cd071d2a9bf082f5abc6ec
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/goblint-cil/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/goblint-cil/default.nix

diff --git a/pkgs/development/ocaml-modules/goblint-cil/default.nix b/pkgs/development/ocaml-modules/goblint-cil/default.nix
new file mode 100644
index 000000000000..552585e1d0d2
--- /dev/null
+++ b/pkgs/development/ocaml-modules/goblint-cil/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  hevea,
+  zarith,
+  dune-configurator,
+  stdlib-shims,
+  ppx_deriving_yojson,
+  yojson,
+  findlib,
+  cppo,
+  gcc,
+  perl,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "goblint-cil";
+  version = "2.1.1";
+
+  minimalOCamlVersion = "4.12";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "goblint";
+    repo = "cil";
+    tag = finalAttrs.version;
+    hash = "sha256-nfu8LqTNyx/pkTlAHSay8q3KSYQ+asNAnnZjPUhkNwg=";
+  };
+
+  nativeBuildInputs = [
+    hevea
+    cppo
+    gcc
+  ];
+
+  propagatedBuildInputs = [
+    zarith
+    dune-configurator
+    stdlib-shims
+    ppx_deriving_yojson
+    yojson
+    findlib
+    perl
+  ];
+
+  # Currently broken, doesn't properly pass all tests, fails with many compile errors
+  doCheck = false;
+
+  meta = {
+    description = "Front-end for the C programming language that facilitates program analysis and transformation";
+    homepage = "https://goblint.github.io/cil/";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 04ade6b44b98..c5e6b6ccefa2 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -788,6 +788,8 @@ let
           inherit (pkgs) gnuplot;
         };
 
+        goblint-cil = callPackage ../development/ocaml-modules/goblint-cil { };
+
         grace = callPackage ../development/ocaml-modules/grace { };
 
         graphics = callPackage ../development/ocaml-modules/graphics { };
