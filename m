From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] why3: migrate to by-name
Date: Sun, 22 Feb 2026 14:29:07 +0000
Message-ID: <493042.patch.c4677eef0931@nixpkgs.nixlore.dev>
In-Reply-To: <493042@nixpkgs.nixlore.dev>
References: <493042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493042/commits/c4677eef0931ff04a129bec484e1e687cc52ef91
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/why3/default.nix            | 117 -----------------
 .../science/logic/why3/with-provers.nix       |  38 ------
 pkgs/by-name/wh/why3/package.nix              | 118 ++++++++++++++++++
 pkgs/by-name/wh/why3/with-provers.nix         |  38 ++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 156 insertions(+), 157 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/why3/default.nix
 delete mode 100644 pkgs/applications/science/logic/why3/with-provers.nix
 create mode 100644 pkgs/by-name/wh/why3/package.nix
 create mode 100644 pkgs/by-name/wh/why3/with-provers.nix

diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
deleted file mode 100644
index 62b81678fec5..000000000000
--- a/pkgs/applications/science/logic/why3/default.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  callPackage,
-  fetchurl,
-  lib,
-  stdenv,
-  ocamlPackages,
-  coqPackages,
-  rubber,
-  hevea,
-  emacs,
-  version ? "1.8.2",
-  ideSupport ? true,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "why3";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://why3.gitlabpages.inria.fr/releases/${pname}-${version}.tar.gz";
-    hash =
-      {
-        "1.8.2" = "sha256-t9ES7dW8zmvM4AI9K8g06yrhocQteupE/6Ek1km1C+o=";
-        "1.7.2" = "sha256-VaSG/FiO2MDdSSFXGJJrIylQx0LPwtT8AF7TpPVZhCQ=";
-        "1.6.0" = "sha256-hFvM6kHScaCtcHCc6Vezl9CR7BFbiKPoTEh7kj0ZJxw=";
-      }
-      ."${version}";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs =
-    lib.optional ideSupport wrapGAppsHook3
-    ++ (with ocamlPackages; [
-      ocaml
-      findlib
-      menhir
-    ])
-    ++ [
-      # Coq Support
-      coqPackages.coq
-    ];
-
-  buildInputs =
-    with ocamlPackages;
-    [
-      ocamlgraph
-      zarith
-      # Emacs compilation of why3.el
-      emacs
-      # Documentation
-      rubber
-      hevea
-    ]
-    ++
-      lib.optional ideSupport
-        # GUI
-        lablgtk3-sourceview3
-    ++ [
-      # WebIDE
-      js_of_ocaml
-      js_of_ocaml-ppx
-      # S-expression output for why3pp
-      ppx_deriving
-      ppx_sexp_conv
-    ]
-    ++
-      # Coq Support
-      (with coqPackages; [
-        coq
-        flocq
-      ]);
-
-  propagatedBuildInputs = with ocamlPackages; [
-    camlzip
-    menhirLib
-    (if lib.versionAtLeast version "1.8.0" then zarith else num)
-    re
-    sexplib
-  ];
-
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    "--enable-verbose-make"
-    (lib.enableFeature ideSupport "ide")
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  installTargets = [
-    "install"
-    "install-lib"
-  ];
-
-  postInstall = ''
-    mkdir -p $dev/lib
-    mv $out/lib/ocaml $dev/lib/
-  '';
-
-  passthru.withProvers = callPackage ./with-provers.nix { };
-
-  meta = {
-    description = "Platform for deductive program verification";
-    homepage = "https://why3.lri.fr/";
-    license = lib.licenses.lgpl21;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      vbgl
-    ];
-  };
-}
diff --git a/pkgs/applications/science/logic/why3/with-provers.nix b/pkgs/applications/science/logic/why3/with-provers.nix
deleted file mode 100644
index 4d9f06475e97..000000000000
--- a/pkgs/applications/science/logic/why3/with-provers.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  stdenv,
-  makeWrapper,
-  runCommand,
-  why3,
-}:
-provers:
-let
-  configAwkScript = runCommand "why3-conf.awk" { inherit provers; } ''
-    for p in $provers; do
-      for b in $p/bin/*; do
-        BASENAME=$(basename $b)
-        echo "/^command =/{ gsub(\"$BASENAME\", \"$b\") }" >> $out
-      done
-    done
-    echo '{ print }' >> $out
-  '';
-in
-stdenv.mkDerivation {
-  pname = "${why3.pname}-with-provers";
-  version = why3.version;
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ why3 ] ++ provers;
-
-  dontUnpack = true;
-
-  buildPhase = ''
-    mkdir -p $out/share/why3/
-    why3 config detect -C $out/share/why3/why3.conf
-    awk -i inplace -f ${configAwkScript} $out/share/why3/why3.conf
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    makeWrapper ${why3}/bin/why3 $out/bin/why3 --add-flags "--config $out/share/why3/why3.conf"
-  '';
-}
diff --git a/pkgs/by-name/wh/why3/package.nix b/pkgs/by-name/wh/why3/package.nix
new file mode 100644
index 000000000000..842b98765e5e
--- /dev/null
+++ b/pkgs/by-name/wh/why3/package.nix
@@ -0,0 +1,118 @@
+{
+  callPackage,
+  fetchurl,
+  lib,
+  stdenv,
+  ocamlPackages,
+  coqPackages ? coqPackages_8_20,
+  coqPackages_8_20,
+  rubber,
+  hevea,
+  emacs,
+  version ? "1.8.2",
+  ideSupport ? true,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "why3";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://why3.gitlabpages.inria.fr/releases/${pname}-${version}.tar.gz";
+    hash =
+      {
+        "1.8.2" = "sha256-t9ES7dW8zmvM4AI9K8g06yrhocQteupE/6Ek1km1C+o=";
+        "1.7.2" = "sha256-VaSG/FiO2MDdSSFXGJJrIylQx0LPwtT8AF7TpPVZhCQ=";
+        "1.6.0" = "sha256-hFvM6kHScaCtcHCc6Vezl9CR7BFbiKPoTEh7kj0ZJxw=";
+      }
+      ."${version}";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs =
+    lib.optional ideSupport wrapGAppsHook3
+    ++ (with ocamlPackages; [
+      ocaml
+      findlib
+      menhir
+    ])
+    ++ [
+      # Coq Support
+      coqPackages.coq
+    ];
+
+  buildInputs =
+    with ocamlPackages;
+    [
+      ocamlgraph
+      zarith
+      # Emacs compilation of why3.el
+      emacs
+      # Documentation
+      rubber
+      hevea
+    ]
+    ++
+      lib.optional ideSupport
+        # GUI
+        lablgtk3-sourceview3
+    ++ [
+      # WebIDE
+      js_of_ocaml
+      js_of_ocaml-ppx
+      # S-expression output for why3pp
+      ppx_deriving
+      ppx_sexp_conv
+    ]
+    ++
+      # Coq Support
+      (with coqPackages; [
+        coq
+        flocq
+      ]);
+
+  propagatedBuildInputs = with ocamlPackages; [
+    camlzip
+    menhirLib
+    (if lib.versionAtLeast version "1.8.0" then zarith else num)
+    re
+    sexplib
+  ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--enable-verbose-make"
+    (lib.enableFeature ideSupport "ide")
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  installTargets = [
+    "install"
+    "install-lib"
+  ];
+
+  postInstall = ''
+    mkdir -p $dev/lib
+    mv $out/lib/ocaml $dev/lib/
+  '';
+
+  passthru.withProvers = callPackage ./with-provers.nix { };
+
+  meta = {
+    description = "Platform for deductive program verification";
+    homepage = "https://why3.lri.fr/";
+    license = lib.licenses.lgpl21;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      vbgl
+    ];
+  };
+}
diff --git a/pkgs/by-name/wh/why3/with-provers.nix b/pkgs/by-name/wh/why3/with-provers.nix
new file mode 100644
index 000000000000..4d9f06475e97
--- /dev/null
+++ b/pkgs/by-name/wh/why3/with-provers.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  makeWrapper,
+  runCommand,
+  why3,
+}:
+provers:
+let
+  configAwkScript = runCommand "why3-conf.awk" { inherit provers; } ''
+    for p in $provers; do
+      for b in $p/bin/*; do
+        BASENAME=$(basename $b)
+        echo "/^command =/{ gsub(\"$BASENAME\", \"$b\") }" >> $out
+      done
+    done
+    echo '{ print }' >> $out
+  '';
+in
+stdenv.mkDerivation {
+  pname = "${why3.pname}-with-provers";
+  version = why3.version;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ why3 ] ++ provers;
+
+  dontUnpack = true;
+
+  buildPhase = ''
+    mkdir -p $out/share/why3/
+    why3 config detect -C $out/share/why3/why3.conf
+    awk -i inplace -f ${configAwkScript} $out/share/why3/why3.conf
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    makeWrapper ${why3}/bin/why3 $out/bin/why3 --add-flags "--config $out/share/why3/why3.conf"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00c7d1d8dc99..4e1180848cbb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10383,8 +10383,6 @@ with pkgs;
     inherit (ocaml-ng.ocamlPackages_4_14_unsafe_string) ocaml camlp4;
   };
 
-  why3 = callPackage ../applications/science/logic/why3 { coqPackages = coqPackages_8_20; };
-
   tlaps = callPackage ../applications/science/logic/tlaplus/tlaps.nix {
     inherit (ocaml-ng.ocamlPackages_4_14_unsafe_string) ocaml;
   };
