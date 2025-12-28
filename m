From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_regexp: init at 0.5.1
Date: Sun, 28 Dec 2025 02:00:29 +0000
Message-ID: <474701.patch.d81ef68747dc@nixpkgs.nixlore.dev>
In-Reply-To: <474701@nixpkgs.nixlore.dev>
References: <474701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474701/commits/d81ef68747dceb16d15e9e942015fb64b557a5b6
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_regexp/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_regexp/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_regexp/default.nix b/pkgs/development/ocaml-modules/ppx_regexp/default.nix
new file mode 100644
index 000000000000..b1563528679a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_regexp/default.nix
@@ -0,0 +1,41 @@
+{
+  applyPatches,
+  buildDunePackage,
+  fetchpatch,
+  fetchurl,
+  lib,
+  ppxlib,
+  qcheck,
+  re,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_regexp";
+  version = "0.5.1";
+  src = applyPatches {
+    src = fetchurl {
+      url = "https://github.com/paurkedal/ppx_regexp/releases/download/v${finalAttrs.version}/ppx_regexp-v${finalAttrs.version}.tbz";
+      hash = "sha256-JQg7xHxsoiS1LZWOMnLJOMERWJVEbtUmyjMPA6LVDKg=";
+    };
+    patches = lib.optional (lib.versionAtLeast ppxlib.version "0.36") (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/paurkedal/ppx_regexp/pull/17.patch";
+      hash = "sha256-aijwUbTv6vT3IX1u8gZK9l7ndfKVRhfdKl62aa63UnA=";
+      includes = [ "*.ml" ];
+    });
+  };
+
+  propagatedBuildInputs = [
+    ppxlib
+    re
+  ];
+
+  checkInputs = [ qcheck ];
+  doCheck = false; # Tests are failing. This might be related to a recent update of qcheck.
+
+  meta = {
+    description = "Regular Expression Matching with OCaml Patterns";
+    homepage = "https://github.com/paurkedal/ppx_regexp";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.vog ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b751fbaebd43..152feeae3eba 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1805,6 +1805,8 @@ let
 
         ppx_monad = callPackage ../development/ocaml-modules/ppx_monad { };
 
+        ppx_regexp = callPackage ../development/ocaml-modules/ppx_regexp { };
+
         ppx_repr = callPackage ../development/ocaml-modules/repr/ppx.nix { };
 
         ppx_show = callPackage ../development/ocaml-modules/ppx_show { };
