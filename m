From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.coq-lsp: rename to rocq-lsp
Date: Fri, 06 Nov 2026 20:11:36 +0000
Message-ID: <584142.patch.3cd316db02b3@nixpkgs.nixlore.dev>
In-Reply-To: <584142@nixpkgs.nixlore.dev>
References: <584142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584142/commits/3cd316db02b3541b5b826da8969ac6dd347acfc4
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the upstream rename and repository move to
https://github.com/rocq-community/rocq-lsp.

Build against rocq-core directly for Rocq 9.x, keeping coq-lsp as a
compatibility alias. Retain legacy Coq support and refresh its metadata.

Signed-off-by: Ali Caglayan <alizter@gmail.com>
Assisted-by: pi (gpt-6.1-sol)
---
 .../rocq-modules/coq-lsp/default.nix          |  9 ++-
 .../rocq-modules/rocq-lsp/default.nix         | 76 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  3 +-
 3 files changed, 83 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/rocq-lsp/default.nix

diff --git a/pkgs/development/rocq-modules/coq-lsp/default.nix b/pkgs/development/rocq-modules/coq-lsp/default.nix
index b1c4a2105c17..f088c0537e5d 100644
--- a/pkgs/development/rocq-modules/coq-lsp/default.nix
+++ b/pkgs/development/rocq-modules/coq-lsp/default.nix
@@ -9,7 +9,8 @@
 
 (mkCoqDerivation rec {
   pname = "coq-lsp";
-  owner = "ejgallego";
+  owner = "rocq-community";
+  repo = "rocq-lsp";
   namePrefix = [ ];
 
   useDune = true;
@@ -84,10 +85,10 @@
 
   meta = {
     description = "Language Server Protocol and VS Code Extension for Coq";
-    homepage = "https://github.com/ejgallego/coq-lsp";
-    changelog = "https://github.com/ejgallego/coq-lsp/blob/${defaultVersion}/CHANGES.md";
+    homepage = "https://github.com/rocq-community/rocq-lsp";
+    changelog = "https://github.com/rocq-community/rocq-lsp/blob/${defaultVersion}/CHANGES.md";
     maintainers = with lib.maintainers; [ alizter ];
-    license = lib.licenses.lgpl21Only;
+    license = lib.licenses.lgpl21Plus;
   };
 }).overrideAttrs
   (
diff --git a/pkgs/development/rocq-modules/rocq-lsp/default.nix b/pkgs/development/rocq-modules/rocq-lsp/default.nix
new file mode 100644
index 000000000000..b2325d0bde61
--- /dev/null
+++ b/pkgs/development/rocq-modules/rocq-lsp/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  mkRocqDerivation,
+  rocq-core,
+  makeWrapper,
+  version ? null,
+}:
+
+mkRocqDerivation rec {
+  pname = "rocq-lsp";
+  owner = "rocq-community";
+  namePrefix = [ ];
+
+  useDune = true;
+  # Upstream still uses coq-lsp as the Dune package and executable name.
+  opam-name = "coq-lsp";
+
+  release."0.2.3+9.0".hash = "sha256-eZMM4gYRXQroEIKz6XlffyHNYryEF5dIeIoVbEulh6M=";
+  release."0.2.4+9.0".hash = "sha256-ICPdNxJODNqmUErdTkNk7s52MRuINWLbAPm0rmXFW18=";
+  release."0.2.4+9.1".hash = "sha256-HNHA2vbX70oZkd4QtbP28UbTRXatqxJdxw1OWDVDE8U=";
+  release."0.2.5+9.0".hash = "sha256-nbMf7xziBYoBH0F8YBUEybCHSdsaOxlqXnyngeQNg3c=";
+  release."0.2.5+9.1".hash = "sha256-PzIgo15zI3JjibT8GzyHdTwofd3IF6eRmUc47NveH70=";
+
+  inherit version;
+  defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
+    with lib.versions;
+    lib.switch rocq-core.rocq-version [
+      (case (isEq "9.0") "0.2.5+9.0")
+      (case (isEq "9.1") "0.2.5+9.1")
+    ] null;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    dune install -p coq-lsp --prefix=$out --libdir $OCAMLFIND_DESTDIR
+    for program in $out/bin/*; do
+      wrapProgram "$program" --prefix OCAMLPATH : "$OCAMLFIND_DESTDIR" --prefix OCAMLPATH : "$OCAMLPATH"
+    done
+    runHook postInstall
+  '';
+
+  propagatedBuildInputs = with rocq-core.ocamlPackages; [
+    cmdliner
+    dune-build-info
+    findlib
+    logs
+    lwt
+    memprof-limits
+    menhir
+    ppx_deriving
+    ppx_deriving_yojson
+    ppx_import
+    ppx_sexp_conv
+    ppx_compare
+    ppx_hash
+    sexplib
+    tyxml
+    uri
+    yojson
+  ];
+
+  meta = {
+    description = "Language server for the Rocq Prover";
+    homepage = "https://github.com/rocq-community/rocq-lsp";
+    changelog = "https://github.com/rocq-community/rocq-lsp/blob/${
+      if version != null then version else defaultVersion
+    }/CHANGES.md";
+    mainProgram = "coq-lsp";
+    maintainers = with lib.maintainers; [ alizter ];
+    license = lib.licenses.lgpl21Plus;
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 420e0d827d51..ee323deeca2c 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -100,7 +100,6 @@ let
       coq-hammer-tactics = callPackage ../development/rocq-modules/coq-hammer/tactics.nix { };
       CoqMatrix = callPackage ../development/rocq-modules/coq-matrix { };
       coq-haskell = callPackage ../development/rocq-modules/coq-haskell { };
-      coq-lsp = callPackage ../development/rocq-modules/coq-lsp { };
       coq-record-update = callPackage ../development/rocq-modules/coq-record-update { };
       coq-tactical = callPackage ../development/rocq-modules/coq-tactical { };
       coqeal = callPackage ../development/rocq-modules/coqeal (
@@ -220,6 +219,8 @@ let
       rewriter = callPackage ../development/rocq-modules/rewriter { };
       rocq-elpi = callPackage ../development/rocq-modules/rocq-elpi { };
       coq-elpi = self.rocq-elpi;
+      rocq-lsp = callPackage ../development/rocq-modules/rocq-lsp { };
+      coq-lsp = self.rocq-lsp;
       rocqide-server = callPackage ../development/rocq-modules/rocqide-server { };
       rocqide = callPackage ../development/rocq-modules/rocqide { };
       rocqnavi = callPackage ../development/rocq-modules/rocqnavi { };
