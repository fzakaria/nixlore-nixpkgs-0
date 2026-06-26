From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ocamlPackages.mlcuddidl: init at 3.0.8
Date: Fri, 26 Jun 2026 13:05:43 +0000
Message-ID: <535648.patch.bff4c7a9a9bd@nixpkgs.nixlore.dev>
In-Reply-To: <535648@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648/commits/bff4c7a9a9bd1ebd767c1ca16e26216150508c70
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mlcuddidl/default.nix       | 61 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mlcuddidl/default.nix

diff --git a/pkgs/development/ocaml-modules/mlcuddidl/default.nix b/pkgs/development/ocaml-modules/mlcuddidl/default.nix
new file mode 100644
index 000000000000..d503a106dcff
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mlcuddidl/default.nix
@@ -0,0 +1,61 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  ocaml,
+  findlib,
+  camlidl,
+  m4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ocaml${ocaml.version}-mlcuddidl";
+  version = "3.0.8";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "nberth";
+    repo = "mlcuddidl";
+    domain = "framagit.org";
+    tag = finalAttrs.version;
+    hash = "sha256-2tyZ1O8XARsJwU/+R7nM18hIPMYPk5JgbqgIzM9Xzfg=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '-ccopt "' '-ccopt="'
+    substituteInPlace ocamlpack \
+      --replace-fail '/bin/rm' 'rm'
+  '';
+
+  postConfigure = ''
+    mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/stublibs
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    ocaml
+    findlib
+    camlidl
+    m4
+  ];
+
+  buildInputs = [
+    camlidl # otherwise, ocamlfind: Package `camlidl' not found
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
+
+  meta = {
+    description = "C library offering an interface to the CUDD BDD library for OCaml";
+    homepage = "https://pop-art.inrialpes.fr/people/bjeannet/mlxxxidl-forge/mlcuddidl/index.html";
+    license = with lib.licenses; [
+      bsd3 # cudd
+      lgpl21Only # mlcuddidl
+    ];
+    maintainers = with lib.maintainers; [ luc65r ];
+    broken = lib.versionAtLeast ocaml.version "5.0";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 70fe3fe6ede3..8b2b8444025f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1373,6 +1373,8 @@ let
 
         mlbdd = callPackage ../development/ocaml-modules/mlbdd { };
 
+        mlcuddidl = callPackage ../development/ocaml-modules/mlcuddidl { };
+
         mldoc = callPackage ../development/ocaml-modules/mldoc { };
 
         mlgmpidl = callPackage ../development/ocaml-modules/mlgmpidl { };
