From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.rocqnavi: init at 0.5.0
Date: Wed, 30 Jul 2025 17:08:05 +0000
Message-ID: <429647.patch.935a14829eab@nixpkgs.nixlore.dev>
In-Reply-To: <429647@nixpkgs.nixlore.dev>
References: <429647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429647/commits/935a14829eabfc687421d503d117e9da482023e9
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/rocqnavi/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/rocq-modules/rocqnavi/default.nix

diff --git a/pkgs/development/rocq-modules/rocqnavi/default.nix b/pkgs/development/rocq-modules/rocqnavi/default.nix
new file mode 100644
index 000000000000..2971ab9d490b
--- /dev/null
+++ b/pkgs/development/rocq-modules/rocqnavi/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  mkRocqDerivation,
+  which,
+  rocq-core,
+  dune_3,
+  version ? null,
+}:
+
+with lib;
+mkRocqDerivation {
+  pname = "rocqnavi";
+  owner = "affeldt-aist";
+
+  inherit version;
+  defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
+    with versions;
+    switch rocq-core.rocq-version [
+      (case (range "9.0" "9.2") "0.5.0")
+      ## Example of possible dependencies
+      # { case = range "8.13" "8.14"; out = "1.2.0"; }
+      ## other predicates are `isLe v`, `isLt v`, `isGe v`, `isGt v`, `isEq v` etc
+    ] null;
+  release = {
+    "0.5.0".sha256 = "sha256-pmK4gD5ccerjr2UVgwGIVbjH/RiXdYQq79/XFetiHZg=";
+  };
+  releaseRev = v: "rocqnavi." + v;
+
+  nativeBuildInputs =
+    let
+      ocamlpkgs = rocq-core.ocamlPackages;
+    in
+    [
+      dune_3
+      ocamlpkgs.yojson
+      ocamlpkgs.dune-glob
+    ];
+
+  ## Does the package contain OCaml code?
+  mlPlugin = true;
+  buildPhase = "make";
+  preInstallPhase = "mkdit $(out)/bin";
+  installFlags = [ "BINDIR=$(out)/bin" ];
+
+  meta = {
+    description = "Rocqnavi: an HTML documentation generator for Rocq prover";
+    maintainers = with maintainers; [ cohencyril ];
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 34af9d8c93a5..3604cd9423e1 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -61,6 +61,7 @@ let
       parseque = callPackage ../development/rocq-modules/parseque { };
       relation-algebra = callPackage ../development/rocq-modules/relation-algebra { };
       rocq-elpi = callPackage ../development/rocq-modules/rocq-elpi { };
+      rocqnavi = callPackage ../development/rocq-modules/rocqnavi { };
       stdlib = callPackage ../development/rocq-modules/stdlib { };
       stdpp = callPackage ../development/rocq-modules/stdpp { };
       vsrocq-language-server = callPackage ../development/rocq-modules/vsrocq-language-server { };
