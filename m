From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moreutils: migrate to by-name
Date: Fri, 06 Nov 2026 13:05:48 +0000
Message-ID: <584004.patch.fe18cfec3989@nixpkgs.nixlore.dev>
In-Reply-To: <584004@nixpkgs.nixlore.dev>
References: <584004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584004/commits/fe18cfec3989ee25ca7272e0d0915f7c512422c6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moreutils/package.nix | 74 +++++++++++++++++++++++++++
 pkgs/tools/misc/moreutils/default.nix | 74 ---------------------------
 pkgs/top-level/all-packages.nix       |  4 --
 3 files changed, 74 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/mo/moreutils/package.nix
 delete mode 100644 pkgs/tools/misc/moreutils/default.nix

diff --git a/pkgs/by-name/mo/moreutils/package.nix b/pkgs/by-name/mo/moreutils/package.nix
new file mode 100644
index 000000000000..9164f648091c
--- /dev/null
+++ b/pkgs/by-name/mo/moreutils/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  libxml2,
+  libxslt,
+  docbook_xsl,
+  docbook_xml_dtd_44,
+  makeWrapper,
+  parallel, # for its priority
+  perl, # for pod2man
+  cctools,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "moreutils";
+  version = "0.70";
+
+  src = fetchgit {
+    url = "git://git.joeyh.name/moreutils";
+    tag = finalAttrs.version;
+    hash = "sha256-71ACHzzk258U4q2L7GJ59mrMZG99M7nQkcH4gHafGP0=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    makeWrapper
+    perl
+    libxml2
+    libxslt
+    docbook_xsl
+    docbook_xml_dtd_44
+  ];
+  buildInputs = [
+    (perl.withPackages (p: [
+      p.IPCRun
+      p.TimeDate
+      p.TimeDuration
+    ]))
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools
+  ];
+
+  makeFlags = [
+    "CC=${lib.getExe stdenv.cc}"
+    "DOCBOOKXSL=${docbook_xsl}/xml/xsl/docbook"
+    "INSTALL_BIN=install"
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    # No nicer place to find latest release.
+    url = "git://git.joeyh.name/moreutils";
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Growing collection of the unix tools that nobody thought to write long ago when unix was young";
+    homepage = "https://joeyh.name/code/moreutils/";
+    maintainers = with lib.maintainers; [
+      koral
+      pSub
+    ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.gpl2Plus;
+
+    # If somebody explicitly installs GNU parallel, they probably want
+    # its parallel executable instead of moreutils'.
+    priority = (parallel.meta.priority or lib.meta.defaultPriority) + 1;
+  };
+})
diff --git a/pkgs/tools/misc/moreutils/default.nix b/pkgs/tools/misc/moreutils/default.nix
deleted file mode 100644
index 2f5c4d4014bf..000000000000
--- a/pkgs/tools/misc/moreutils/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  libxml2,
-  libxslt,
-  docbook-xsl,
-  docbook_xml_dtd_44,
-  makeWrapper,
-  parallel, # for its priority
-  perl, # for pod2man
-  cctools,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "moreutils";
-  version = "0.70";
-
-  src = fetchgit {
-    url = "git://git.joeyh.name/moreutils";
-    tag = finalAttrs.version;
-    hash = "sha256-71ACHzzk258U4q2L7GJ59mrMZG99M7nQkcH4gHafGP0=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    makeWrapper
-    perl
-    libxml2
-    libxslt
-    docbook-xsl
-    docbook_xml_dtd_44
-  ];
-  buildInputs = [
-    (perl.withPackages (p: [
-      p.IPCRun
-      p.TimeDate
-      p.TimeDuration
-    ]))
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools
-  ];
-
-  makeFlags = [
-    "CC=${lib.getExe stdenv.cc}"
-    "DOCBOOKXSL=${docbook-xsl}/xml/xsl/docbook"
-    "INSTALL_BIN=install"
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  passthru.updateScript = gitUpdater {
-    # No nicer place to find latest release.
-    url = "git://git.joeyh.name/moreutils";
-  };
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Growing collection of the unix tools that nobody thought to write long ago when unix was young";
-    homepage = "https://joeyh.name/code/moreutils/";
-    maintainers = with lib.maintainers; [
-      koral
-      pSub
-    ];
-    platforms = lib.platforms.all;
-    license = lib.licenses.gpl2Plus;
-
-    # If somebody explicitly installs GNU parallel, they probably want
-    # its parallel executable instead of moreutils'.
-    priority = (parallel.meta.priority or lib.meta.defaultPriority) + 1;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0fcc237aa078..a37f59f0636f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2362,10 +2362,6 @@ with pkgs;
 
   molecule = with python3Packages; toPythonApplication molecule;
 
-  moreutils = callPackage ../tools/misc/moreutils {
-    docbook-xsl = docbook_xsl;
-  };
-
   mtr-gui = mtr.override { withGtk = true; };
 
   multitran = recurseIntoAttrs (
