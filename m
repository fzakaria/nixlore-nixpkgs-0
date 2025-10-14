From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catala: Init at 1.0.0
Date: Tue, 14 Oct 2025 11:56:10 +0000
Message-ID: <451934.patch.eb9af1c1c674@nixpkgs.nixlore.dev>
In-Reply-To: <451934@nixpkgs.nixlore.dev>
References: <451934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451934/commits/eb9af1c1c674c985c15ce5183aed9893d5e2b1ec
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catala-format/package.nix |  58 ++++++++++++
 pkgs/by-name/ca/catala-lsp/package.nix    |  58 ++++++++++++
 pkgs/by-name/ca/catala/package.nix        | 105 ++++++++++++++++++++++
 3 files changed, 221 insertions(+)
 create mode 100644 pkgs/by-name/ca/catala-format/package.nix
 create mode 100644 pkgs/by-name/ca/catala-lsp/package.nix
 create mode 100644 pkgs/by-name/ca/catala/package.nix

diff --git a/pkgs/by-name/ca/catala-format/package.nix b/pkgs/by-name/ca/catala-format/package.nix
new file mode 100644
index 000000000000..7bf263fa5a02
--- /dev/null
+++ b/pkgs/by-name/ca/catala-format/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+
+  # OCaml packages
+  ocamlPackages,
+
+  # Other dependencies
+  topiary,
+}:
+
+let
+  buildDunePackage = ocamlPackages.buildDunePackage;
+in
+
+buildDunePackage rec {
+  pname = "catala-format";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "CatalaLang";
+    repo = "catala-format";
+    tag = version;
+    sha256 = "sha256-3LbJCwIggLzsA5Cr4UcHIomxG9J5cTdBhkaJPGqZO1k=";
+  };
+
+  doCheck = true;
+
+  buildInputs = with ocamlPackages; [
+    re
+    cmdliner
+    lwt
+    topiary
+  ];
+
+  checkInputs = with ocamlPackages; [
+    lwt
+  ];
+
+  postInstall = ''
+    install -Dm444 catala.scm -t $out/share/queries
+    install -Dm444 catala.ncl -t $out/share/configs
+  '';
+
+  env.TOPIARY_CONFIG_FILE = "${placeholder "out"}/share/configs/catala.ncl";
+  env.TOPIARY_LANGUAGE_DIR = "${placeholder "out"}/share/queries";
+
+  meta = {
+    description = "Catala Code Formatting tool";
+    homepage = "https://catala-lang.org/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      mrdev023
+      jk
+    ];
+  };
+}
diff --git a/pkgs/by-name/ca/catala-lsp/package.nix b/pkgs/by-name/ca/catala-lsp/package.nix
new file mode 100644
index 000000000000..7b85ac935885
--- /dev/null
+++ b/pkgs/by-name/ca/catala-lsp/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+
+  # OCaml packages
+  ocamlPackages,
+
+  # Other dependencies
+  catala,
+}:
+
+let
+  buildDunePackage = ocamlPackages.buildDunePackage;
+in
+
+buildDunePackage rec {
+  pname = "catala-lsp";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "CatalaLang";
+    repo = "catala-language-server";
+    tag = version;
+    sha256 = "sha256-E97Y6sPrDU6xxzY1zHP3lH94Ol3sO8gvmghnBZYLr6g=";
+  };
+
+  doCheck = true;
+
+  nativeBuildInputs = with ocamlPackages; [
+    atdgen
+  ];
+
+  buildInputs = with ocamlPackages; [
+    catala
+    logs
+    uri
+    linol
+    linol-lwt
+    dap
+    atdgen-runtime
+    ptime
+  ];
+
+  checkInputs = with ocamlPackages; [
+    qcheck
+    tezt
+  ];
+
+  meta = {
+    description = "Catala LSP server";
+    homepage = "https://catala-lang.org/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      mrdev023
+      jk
+    ];
+  };
+}
diff --git a/pkgs/by-name/ca/catala/package.nix b/pkgs/by-name/ca/catala/package.nix
new file mode 100644
index 000000000000..c4830cc329ab
--- /dev/null
+++ b/pkgs/by-name/ca/catala/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # OCaml packages
+  ocamlPackages,
+
+  # Other dependencies
+  ocaml-crunch,
+
+  # Runtime dependencies
+  ninja, # Required for the build-system of catala
+
+  pythonSupport ?
+    lib.meta.availableOn stdenv.hostPlatform python3
+    # Building with python in pkgsStatic gives this error:
+    #  checking how to link an embedded Python application... configure: error: could not find shared library for Python
+    && !stdenv.hostPlatform.isStatic
+    # configure tries to call the python executable
+    && stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  python3,
+
+  javaSupport ?
+    lib.meta.availableOn stdenv.hostPlatform jdk21_headless
+    # configure tries to call the java executable
+    && stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  jdk21_headless,
+}:
+
+let
+  buildDunePackage = ocamlPackages.buildDunePackage;
+in
+
+buildDunePackage rec {
+  pname = "catala";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "CatalaLang";
+    repo = "catala";
+    tag = version;
+    sha256 = "sha256-NZBtWFb7LeMF2C3WT/h3XAuR/LX1LLHDb51b2qBt3QM=";
+  };
+
+  nativeBuildInputs = [
+    ocaml-crunch
+    ocamlPackages.cppo
+    ocamlPackages.menhir
+    ocamlPackages.menhirLib
+    ocamlPackages.js_of_ocaml
+  ];
+
+  doCheck = true;
+
+  propagatedBuildInputs =
+    with ocamlPackages;
+    [
+      ocolor
+      bindlib
+      cmdliner
+      js_of_ocaml
+      js_of_ocaml-ppx
+      menhir
+      menhirLib
+      ocamlgraph
+      re
+      sedlex
+      uucp
+      ubase
+      zarith
+      zarith_stubs_js
+      yojson
+      crunch
+      alcotest
+      ninja_utils
+      odoc
+      ocamlformat
+      cpdf
+      otoml
+      dates_calc
+      visitors
+      unionFind
+      ninja
+    ]
+    ++ lib.optionals pythonSupport [
+      (python3.withPackages (
+        ps: with ps; [
+          gmpy2
+          python-dateutil
+        ]
+      ))
+    ]
+    ++ lib.optionals javaSupport [ jdk21_headless ];
+
+  meta = {
+    description = "Domain-specific language for deriving faithful-by-construction algorithms from legislative texts";
+    homepage = "https://catala-lang.org/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      mrdev023
+      jk
+    ];
+  };
+}
