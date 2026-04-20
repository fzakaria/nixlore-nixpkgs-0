From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trace-cmd: migrate to by-name
Date: Mon, 20 Apr 2026 19:36:22 +0000
Message-ID: <511847.patch.7eb08d26d397@nixpkgs.nixlore.dev>
In-Reply-To: <511847@nixpkgs.nixlore.dev>
References: <511847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511847/commits/7eb08d26d3976509bf2c840c43cde35930adea73
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trace-cmd/package.nix        | 110 +++++++++++++++++++
 pkgs/os-specific/linux/trace-cmd/default.nix | 110 -------------------
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 110 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/tr/trace-cmd/package.nix
 delete mode 100644 pkgs/os-specific/linux/trace-cmd/default.nix

diff --git a/pkgs/by-name/tr/trace-cmd/package.nix b/pkgs/by-name/tr/trace-cmd/package.nix
new file mode 100644
index 000000000000..b197b90e5aa4
--- /dev/null
+++ b/pkgs/by-name/tr/trace-cmd/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  pkg-config,
+  asciidoc,
+  xmlto,
+  docbook_xsl,
+  docbook_xml_dtd_45,
+  libxslt,
+  libtraceevent,
+  libtracefs,
+  zstd,
+  sourceHighlight,
+  gitUpdater,
+}:
+stdenv.mkDerivation rec {
+  pname = "trace-cmd";
+  version = "3.4";
+
+  src = fetchzip {
+    url = "https://git.kernel.org/pub/scm/utils/trace-cmd/trace-cmd.git/snapshot/trace-cmd-v${version}.tar.gz";
+    hash = "sha256-7IMInvVLIjGcHZvnSzhcne+4ieFa85ep7KMn2Oy9pF8=";
+  };
+
+  # Don't build and install html documentation
+  postPatch = ''
+    sed -i -e '/^all:/ s/html//' -e '/^install:/ s/install-html//' \
+       Documentation{,/trace-cmd,/libtracecmd}/Makefile
+    patchShebangs check-manpages.sh
+  '';
+
+  nativeBuildInputs = [
+    asciidoc
+    libxslt
+    pkg-config
+    xmlto
+    docbook_xsl
+    docbook_xml_dtd_45
+    sourceHighlight
+  ];
+
+  buildInputs = [
+    libtraceevent
+    libtracefs
+    zstd
+  ];
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+    "man"
+    "devman"
+  ];
+
+  env.MANPAGE_DOCBOOK_XSL = "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl";
+
+  dontConfigure = true;
+
+  enableParallelBuilding = true;
+  makeFlags = [
+    # The following values appear in the generated .pc file
+    "prefix=${placeholder "lib"}"
+  ];
+
+  # We do not mention targets (like "doc") explicitly in makeFlags
+  # because the Makefile would not print warnings about too old
+  # libraries (see "warning:" in the Makefile)
+  postBuild = ''
+    make libs doc -j$NIX_BUILD_CORES
+  '';
+
+  installTargets = [
+    "install_cmd"
+    "install_libs"
+    "install_doc"
+  ];
+  installFlags = [
+    "LDCONFIG=false"
+    "bindir=${placeholder "out"}/bin"
+    "mandir=${placeholder "man"}/share/man"
+    "libdir=${placeholder "lib"}/lib"
+    "pkgconfig_dir=${placeholder "dev"}/lib/pkgconfig"
+    "includedir=${placeholder "dev"}/include"
+    "completion_dir=${placeholder "out"}/share/bash-completion/completions"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    # No nicer place to find latest release.
+    url = "https://git.kernel.org/pub/scm/utils/trace-cmd/trace-cmd.git";
+    rev-prefix = "trace-cmd-v";
+  };
+
+  meta = {
+    description = "User-space tools for the Linux kernel ftrace subsystem";
+    mainProgram = "trace-cmd";
+    homepage = "https://www.trace-cmd.org/";
+    license = with lib.licenses; [
+      lgpl21Only
+      gpl2Only
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      basvandijk
+      wentasah
+    ];
+  };
+}
diff --git a/pkgs/os-specific/linux/trace-cmd/default.nix b/pkgs/os-specific/linux/trace-cmd/default.nix
deleted file mode 100644
index b197b90e5aa4..000000000000
--- a/pkgs/os-specific/linux/trace-cmd/default.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  pkg-config,
-  asciidoc,
-  xmlto,
-  docbook_xsl,
-  docbook_xml_dtd_45,
-  libxslt,
-  libtraceevent,
-  libtracefs,
-  zstd,
-  sourceHighlight,
-  gitUpdater,
-}:
-stdenv.mkDerivation rec {
-  pname = "trace-cmd";
-  version = "3.4";
-
-  src = fetchzip {
-    url = "https://git.kernel.org/pub/scm/utils/trace-cmd/trace-cmd.git/snapshot/trace-cmd-v${version}.tar.gz";
-    hash = "sha256-7IMInvVLIjGcHZvnSzhcne+4ieFa85ep7KMn2Oy9pF8=";
-  };
-
-  # Don't build and install html documentation
-  postPatch = ''
-    sed -i -e '/^all:/ s/html//' -e '/^install:/ s/install-html//' \
-       Documentation{,/trace-cmd,/libtracecmd}/Makefile
-    patchShebangs check-manpages.sh
-  '';
-
-  nativeBuildInputs = [
-    asciidoc
-    libxslt
-    pkg-config
-    xmlto
-    docbook_xsl
-    docbook_xml_dtd_45
-    sourceHighlight
-  ];
-
-  buildInputs = [
-    libtraceevent
-    libtracefs
-    zstd
-  ];
-
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-    "man"
-    "devman"
-  ];
-
-  env.MANPAGE_DOCBOOK_XSL = "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl";
-
-  dontConfigure = true;
-
-  enableParallelBuilding = true;
-  makeFlags = [
-    # The following values appear in the generated .pc file
-    "prefix=${placeholder "lib"}"
-  ];
-
-  # We do not mention targets (like "doc") explicitly in makeFlags
-  # because the Makefile would not print warnings about too old
-  # libraries (see "warning:" in the Makefile)
-  postBuild = ''
-    make libs doc -j$NIX_BUILD_CORES
-  '';
-
-  installTargets = [
-    "install_cmd"
-    "install_libs"
-    "install_doc"
-  ];
-  installFlags = [
-    "LDCONFIG=false"
-    "bindir=${placeholder "out"}/bin"
-    "mandir=${placeholder "man"}/share/man"
-    "libdir=${placeholder "lib"}/lib"
-    "pkgconfig_dir=${placeholder "dev"}/lib/pkgconfig"
-    "includedir=${placeholder "dev"}/include"
-    "completion_dir=${placeholder "out"}/share/bash-completion/completions"
-  ];
-
-  passthru.updateScript = gitUpdater {
-    # No nicer place to find latest release.
-    url = "https://git.kernel.org/pub/scm/utils/trace-cmd/trace-cmd.git";
-    rev-prefix = "trace-cmd-v";
-  };
-
-  meta = {
-    description = "User-space tools for the Linux kernel ftrace subsystem";
-    mainProgram = "trace-cmd";
-    homepage = "https://www.trace-cmd.org/";
-    license = with lib.licenses; [
-      lgpl21Only
-      gpl2Only
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      basvandijk
-      wentasah
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5851bf04a461..eb827c776775 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3448,8 +3448,6 @@ with pkgs;
 
   ttp = with python3.pkgs; toPythonApplication ttp;
 
-  trace-cmd = callPackage ../os-specific/linux/trace-cmd { };
-
   translatelocally-models = recurseIntoAttrs (callPackages ../misc/translatelocally-models { });
 
   translatepy = with python3.pkgs; toPythonApplication translatepy;
