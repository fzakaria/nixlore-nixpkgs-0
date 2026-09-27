From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/62] isabelleComponents.isabelle: init at 2025-2
Date: Sun, 27 Sep 2026 12:05:53 +0000
Message-ID: <567461.patch.41dc3cf6f8ff@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/41dc3cf6f8ff11d7930549803a38b6a554fb52e5
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A from source build of isabelle, without the tarball that vendors all
dependencies. This allows us to manage everything ourselves, and only
get what is necessary, building the rest ourselves in nixpkgs.
---
 .../bash_process/default.nix                  |  11 +-
 .../is/isabelleComponents/components.nix      |  71 ++++++-
 .../by-name/is/isabelleComponents/generic.nix | 201 ++++++++++++++++++
 .../is/isabelleComponents/setup/default.nix   |   4 +-
 4 files changed, 275 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/generic.nix

diff --git a/pkgs/by-name/is/isabelleComponents/bash_process/default.nix b/pkgs/by-name/is/isabelleComponents/bash_process/default.nix
index 39d9458c812e..c3c1d6051d89 100644
--- a/pkgs/by-name/is/isabelleComponents/bash_process/default.nix
+++ b/pkgs/by-name/is/isabelleComponents/bash_process/default.nix
@@ -3,19 +3,12 @@
   stdenv,
   perl,
   writeTextFile,
-  fetchFromGitHub,
+  isabelle,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bash_process";
-  version = "2025-2";
-
-  src = fetchFromGitHub {
-    owner = "isabelle-prover";
-    repo = "mirror-isabelle";
-    rev = "8d9ad3f2984ab945542dad1a0802f0c1b0517337";
-    hash = "sha256-/akl9akzL4DFKyZYW7WGLTx20QQiogoNYz1rw79f0o0=";
-  };
+  inherit (isabelle) src version;
 
   nativeBuildInputs = [
     perl
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 4d75becd744c..98235e2f45ec 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -1,10 +1,79 @@
-{ lib, newScope }:
+{
+  lib,
+  newScope,
+  stdenv,
+}:
 
 lib.makeScope newScope (self: {
   # Helpers
   addSettings = self.callPackage ./add-settings.nix { };
+  buildIsabelle = self.callPackage ./generic.nix { };
 
   # Isabelle versions
+  isabelleWithJars =
+    self.buildIsabelle
+      {
+        makeHeap = false;
+        doCheck = false;
+      }
+      (cp: [
+        cp.bash_process
+        cp.flatlaf
+        cp.fonts
+        cp.jdk
+        cp.javamail
+        cp.jedit
+        cp.jfreechart
+        cp.jortho
+        cp.jsvg
+        cp.jsoup
+        cp.kodkodi
+        cp.polyml
+        cp.postgresql_jdbc
+        cp.scala
+        cp.setup
+        cp.solr
+        cp.sqlite
+        cp.xz-java
+        cp.zstd-jni
+      ]);
+
+  isabelleWithProvers = self.buildIsabelle { } (
+    cp:
+    self.isabelleWithJars.componentsFn cp
+    ++ [
+      cp.csdp
+      cp.cvc5
+      cp.e
+      cp.minisat
+      cp.nunchaku
+      cp.smbc
+      cp.spass
+      cp.vampire
+      cp.verit
+      cp.zipperposition
+    ]
+    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform cp.z3) [
+      cp.z3
+    ]
+  );
+
+  isabelle = self.isabelleWithProvers.withComponents (cp: [
+    cp.bib2xhtml
+    cp.elm
+    cp.find_facts_web
+    cp.lipics
+    cp.llncs
+    cp.opam
+    cp.pdfjs
+    cp.prismjs
+    cp.rsync
+    cp.stack
+  ]);
+
+  isabelleWithLinter = self.isabelle.withComponents (cp: [ cp.isabelle-linter ]);
+  isabelleWithVSCodium = self.isabelle.withComponents (cp: [ cp.vscodium ]);
+  isabelleUnfree = self.isabelle.withComponents (cp: [ cp.foiltex ]);
   isabelle-bin = self.callPackage ./binary { };
 
   # Components
diff --git a/pkgs/by-name/is/isabelleComponents/generic.nix b/pkgs/by-name/is/isabelleComponents/generic.nix
new file mode 100644
index 000000000000..e8347cc3932a
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/generic.nix
@@ -0,0 +1,201 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  coreutils,
+  net-tools,
+  rlwrap,
+  procps,
+  makeDesktopItem,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+  jdk,
+  polyml,
+  sha1,
+  gnu-utils,
+  symlinkJoin,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  isabelleComponents,
+  z3,
+  buildIsabelle,
+  bash,
+}:
+
+{
+  makeHeap ? true,
+  doCheck ? lib.meta.availableOn stdenvNoCC.hostPlatform z3,
+}@args:
+
+componentsFn:
+
+let
+  platforms = {
+    x86_64-linux = "x86_64-linux";
+    aarch64-linux = "arm64-linux";
+    aarch64-darwin = "arm64-darwin";
+  };
+
+  platform = platforms."${stdenvNoCC.hostPlatform.system}";
+
+  components = componentsFn isabelleComponents;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "isabelle";
+  version = "2025-2";
+
+  src = fetchFromGitHub {
+    owner = "isabelle-prover";
+    repo = "mirror-isabelle";
+    rev = "8d9ad3f2984ab945542dad1a0802f0c1b0517337";
+    hash = "sha256-/akl9akzL4DFKyZYW7WGLTx20QQiogoNYz1rw79f0o0=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    jdk
+    polyml
+    copyDesktopItems
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    procps
+    desktopToDarwinBundle
+  ];
+
+  buildInputs = [
+    net-tools
+    sha1
+    bash
+  ]
+  ++ components;
+
+  patches = [
+    # Make "isabelle build" work when generating documents
+    # See: https://github.com/NixOS/nixpkgs/issues/289529
+    ./fix-copied-permissions.patch
+  ];
+
+  propagatedBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ procps ];
+
+  postPatch = ''
+    patchShebangs lib/Tools/ bin/
+
+    substituteInPlace src/Pure/ML/ml_settings.scala \
+      --replace-fail 'polyml_home + Path.basic(ml_platform)' 'Path.explode("${polyml}/bin")'
+
+    cat >>etc/components <<EOF
+    #bundled components
+    ${gnu-utils}
+    ${lib.strings.concatLines (map (c: c.settings) components)}
+    EOF
+
+    echo ISABELLE_LINE_EDITOR=${rlwrap}/bin/rlwrap >>etc/settings
+
+    echo "Isabelle${finalAttrs.version}" > etc/ISABELLE_IDENTIFIER
+    echo "Isabelle${finalAttrs.version}" > etc/ISABELLE_TAGS
+
+    substituteInPlace lib/Tools/env \
+      --replace-fail /usr/bin/env ${coreutils}/bin/env
+
+    substituteInPlace src/Tools/Setup/src/Environment.java \
+      --replace-fail 'cmd.add("/usr/bin/env");' "" \
+      --replace-fail 'cmd.add("bash");' "cmd.add(\"$SHELL\");"
+
+    substituteInPlace src/Pure/General/sha1.ML \
+      --replace-fail '"$ML_HOME/" ^ (if ML_System.platform_is_windows then "sha1.dll" else "libsha1.so")' '"${sha1}/lib/libsha1.so"'
+
+    substituteInPlace src/Pure/General/bibtex.scala \
+      --replace-fail '$BIB2XHTML_HOME/main/bib2xhtml.pl' '$ISABELLE_BIB2XHTML'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Stop Isabelle trying to use `/tmp`.
+    user_home="$(bin/isabelle getenv -b ISABELLE_HOME_USER)"
+    mkdir -p "$user_home/etc"
+    echo 'ISABELLE_TMP_PREFIX="$TMPDIR/isabelle"' > "$user_home/etc/settings"
+
+    bin/isabelle scala_build
+  ''
+  + lib.optionalString makeHeap ''
+    echo "Building HOL Heap"
+    bin/isabelle build -j $NIX_BUILD_CORES -v -o system_heaps -b HOL
+  ''
+  + ''
+    runHook postBuild
+  '';
+
+  inherit doCheck;
+  checkPhase = "bin/isabelle build -v HOL-SMT_Examples";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/isabelle
+    cp -r ./* $out/share/isabelle
+    cd $out/share/isabelle
+    bin/isabelle install $out/bin
+
+    # icon
+    mkdir -p "$out/share/icons/hicolor/isabelle/apps"
+    cp "$out/share/isabelle/lib/icons/isabelle.xpm" "$out/share/icons/hicolor/isabelle/apps/"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "isabelle";
+      exec = "isabelle jedit";
+      icon = "isabelle";
+      desktopName = "Isabelle";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Education"
+        "Science"
+        "Math"
+      ];
+    })
+    (makeDesktopItem {
+      name = "isabelle_vscodium";
+      exec = "isabelle vscode";
+      icon = "isabelle";
+      desktopName = "Isabelle (VSCodium)";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Education"
+        "Science"
+        "Math"
+      ];
+    })
+  ];
+
+  passthru = {
+    inherit componentsFn platform;
+
+    withComponents = f: buildIsabelle args (cp: componentsFn cp ++ f cp);
+  };
+
+  meta = {
+    description = "Generic proof assistant";
+    longDescription = ''
+      Isabelle is a generic proof assistant.  It allows mathematical formulas
+      to be expressed in a formal language and provides tools for proving those
+      formulas in a logical calculus.
+    '';
+    homepage = "https://isabelle.in.tum.de/";
+    license = lib.licenses.bsd3;
+    maintainers = [
+      lib.maintainers.jvanbruegge
+      lib.maintainers.sempiternal-aurora
+    ];
+    # need to compile the heaps for host on build
+    # which requires us to use the host polyml toolchain
+    broken = !(stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform);
+    platforms = lib.attrNames platforms;
+  };
+})
diff --git a/pkgs/by-name/is/isabelleComponents/setup/default.nix b/pkgs/by-name/is/isabelleComponents/setup/default.nix
index bde3c8cbe91f..b8e876d08268 100644
--- a/pkgs/by-name/is/isabelleComponents/setup/default.nix
+++ b/pkgs/by-name/is/isabelleComponents/setup/default.nix
@@ -4,13 +4,13 @@
   scala,
   jdk,
   flatlaf,
-  bash_process,
+  isabelle,
   writeTextFile,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "isabelle-setup";
-  inherit (bash_process) src version;
+  inherit (isabelle) src version;
 
   __structuredAttrs = true;
   strictDeps = true;
