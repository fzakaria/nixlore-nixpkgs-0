From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_deriving_variant_string: init at 1.0.1
Date: Sat, 13 Dec 2025 11:28:51 +0000
Message-ID: <470411.patch.90b174e05abc@nixpkgs.nixlore.dev>
In-Reply-To: <470411@nixpkgs.nixlore.dev>
References: <470411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470411/commits/90b174e05abccf23e6c4fdd74ad738893b9e2ab9
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ppx_deriving_variant_string/default.nix   | 34 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 +++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix
new file mode 100644
index 000000000000..c8fe782e271c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  ppxlib,
+  ounit2,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_deriving_variant_string";
+  version = "1.0.1";
+
+  src = fetchurl {
+    url = "https://github.com/ahrefs/ppx_deriving_variant_string/releases/download/${finalAttrs.version}/ppx_deriving_variant_string-${finalAttrs.version}.tbz";
+    hash = "sha256-nSU9LEwPOOQuCpNAVQgBGucHuk5wjJ3dDIj708djLwc=";
+  };
+
+  propagatedBuildInputs = [
+    ppxlib
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    ounit2
+  ];
+
+  meta = {
+    homepage = "https://github.com/ahrefs/ppx_deriving_variant_string";
+    description = "OCaml PPX deriver that generates converters between regular or polymorphic variants and strings.";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.marijanp ];
+    changelog = "https://raw.githubusercontent.com/ahrefs/ppx_deriving_variant_string/${finalAttrs.version}/CHANGES.md";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1d8c79728cfe..a6cc3134f155 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1715,6 +1715,10 @@ let
 
         ppx_deriving_rpc = callPackage ../development/ocaml-modules/ppx_deriving_rpc { };
 
+        ppx_deriving_variant_string =
+          callPackage ../development/ocaml-modules/ppx_deriving_variant_string
+            { };
+
         ppx_deriving_yaml = callPackage ../development/ocaml-modules/ppx_deriving_yaml {
           mdx = mdx.override { inherit logs; };
         };
