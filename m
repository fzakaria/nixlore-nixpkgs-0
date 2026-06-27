From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.rocqnavi: init at 0.5.0
Date: Sat, 27 Jun 2026 06:15:54 +0000
Message-ID: <535921.patch.cbe7fae92176@nixpkgs.nixlore.dev>
In-Reply-To: <535921@nixpkgs.nixlore.dev>
References: <535921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535921/commits/cbe7fae921768104faf748a8e44f74c004a1b6e5
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/rocqnavi/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/rocq-modules/rocqnavi/default.nix

diff --git a/pkgs/development/rocq-modules/rocqnavi/default.nix b/pkgs/development/rocq-modules/rocqnavi/default.nix
new file mode 100644
index 000000000000..1aa8484bd6ba
--- /dev/null
+++ b/pkgs/development/rocq-modules/rocqnavi/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  mkRocqDerivation,
+  rocq-core,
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
+    ] null;
+  release = {
+    "0.5.0".hash = "sha256-pmK4gD5ccerjr2UVgwGIVbjH/RiXdYQq79/XFetiHZg=";
+  };
+  releaseRev = v: "rocqnavi." + v;
+
+  nativeBuildInputs =
+    let
+      ocamlpkgs = rocq-core.ocamlPackages;
+    in
+    [
+      ocamlpkgs.yojson
+      ocamlpkgs.dune-glob
+    ];
+
+  ## Does the package contain OCaml code?
+  mlPlugin = true;
+  buildPhase = "make";
+  preInstallPhase = "mkdir $(out)/bin";
+  installFlags = [ "BINDIR=$(out)/bin" ];
+
+  meta = {
+    description = "Rocqnavi: an HTML documentation generator for Rocq prover";
+    maintainers = with maintainers; [ cohencyril ];
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index ce62650f358a..28b980f6dbfc 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -62,6 +62,7 @@ let
       parseque = callPackage ../development/rocq-modules/parseque { };
       relation-algebra = callPackage ../development/rocq-modules/relation-algebra { };
       rocq-elpi = callPackage ../development/rocq-modules/rocq-elpi { };
+      rocqnavi = callPackage ../development/rocq-modules/rocqnavi { };
       stdlib = callPackage ../development/rocq-modules/stdlib { };
       stdpp = callPackage ../development/rocq-modules/stdpp { };
       vsrocq-language-server = callPackage ../development/rocq-modules/vsrocq-language-server { };
