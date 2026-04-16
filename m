From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] coqPackages.CakeMLExtraction: init at 0.1.0
Date: Thu, 16 Apr 2026 08:19:01 +0000
Message-ID: <510525.patch.d7b9929b8aca@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/d7b9929b8acacb8b35620bbc0fe75c6c52709092
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/CakeMLExtraction/default.nix  | 58 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/coq-modules/CakeMLExtraction/default.nix

diff --git a/pkgs/development/coq-modules/CakeMLExtraction/default.nix b/pkgs/development/coq-modules/CakeMLExtraction/default.nix
new file mode 100644
index 000000000000..320af5310043
--- /dev/null
+++ b/pkgs/development/coq-modules/CakeMLExtraction/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  mkCoqDerivation,
+  coq,
+  ceres-bs,
+  equations,
+  metarocq-erasure-plugin,
+  version ? null,
+}:
+
+(mkCoqDerivation {
+  pname = "CakeMLExtraction";
+  owner = "peregrine-project";
+  repo = "cakeml-backend";
+  opam-name = "rocq-cakeml-extraction";
+
+  inherit version;
+  defaultVersion =
+    let
+      case = coq: mr: out: {
+        cases = [
+          coq
+          mr
+        ];
+        inherit out;
+      };
+    in
+    with lib.versions;
+    lib.switch
+      [
+        coq.coq-version
+        metarocq-erasure-plugin.version
+      ]
+      [
+        (case (range "9.0" "9.1") (range "1.4" "1.5.1") "0.1.0")
+      ]
+      null;
+  release = {
+    "0.1.0".sha256 = "sha256-diDUTj0l4vliov9+Lg8lNRdkLE7JAfJn8OU7J/HgmDE=";
+  };
+  releaseRev = v: "v${v}";
+
+  mlPlugin = false;
+  useDune = false;
+
+  buildInputs = [
+    equations
+    metarocq-erasure-plugin
+    ceres-bs
+  ];
+  propagatedBuildInputs = [ coq.ocamlPackages.findlib ];
+
+  meta = with lib; {
+    homepage = "https://peregrine-project.github.io/";
+    description = "CakeML backend for Peregrine";
+    maintainers = with maintainers; [ _4ever2 ];
+  };
+})
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index b2b98903066c..b0204719a753 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -68,6 +68,7 @@ let
           callPackage ../development/coq-modules/bignums { }
         else
           null;
+      CakeMLExtraction = callPackage ../development/coq-modules/CakeMLExtraction { };
       category-theory = callPackage ../development/coq-modules/category-theory { };
       ceres = callPackage ../development/coq-modules/ceres { };
       ceres-bs = callPackage ../development/coq-modules/ceres-bs { };
