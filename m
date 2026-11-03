From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {python3Packages.,}nftables: migrate to by-name, move inherit statement into python.nix
Date: Tue, 03 Nov 2026 13:24:00 +0000
Message-ID: <582682.patch.67f905288ec7@nixpkgs.nixlore.dev>
In-Reply-To: <582682@nixpkgs.nixlore.dev>
References: <582682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582682/commits/67f905288ec7182f1c1e38d6ca2516d4c40a4ec7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nftables/package.nix        | 98 +++++++++++++++++++++
 pkgs/by-name/nf/nftables/python.nix         | 36 ++++++++
 pkgs/os-specific/linux/nftables/default.nix | 98 ---------------------
 pkgs/os-specific/linux/nftables/python.nix  | 33 -------
 pkgs/top-level/all-packages.nix             |  2 -
 pkgs/top-level/python-packages.nix          |  2 +-
 6 files changed, 135 insertions(+), 134 deletions(-)
 create mode 100644 pkgs/by-name/nf/nftables/package.nix
 create mode 100644 pkgs/by-name/nf/nftables/python.nix
 delete mode 100644 pkgs/os-specific/linux/nftables/default.nix
 delete mode 100644 pkgs/os-specific/linux/nftables/python.nix

diff --git a/pkgs/by-name/nf/nftables/package.nix b/pkgs/by-name/nf/nftables/package.nix
new file mode 100644
index 000000000000..6ba71a0b4b8b
--- /dev/null
+++ b/pkgs/by-name/nf/nftables/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  bison,
+  flex,
+  asciidoc,
+  libxslt,
+  findXMLCatalogs,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  libmnl,
+  libnftnl,
+  libpcap,
+  gmp,
+  jansson,
+  autoreconfHook,
+  withDebugSymbols ? false,
+  withCli ? true,
+  libedit,
+  withXtables ? true,
+  iptables,
+  nixosTests,
+  gitUpdater,
+  ncurses,
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.1.7";
+  pname = "nftables";
+
+  src = fetchurl {
+    url = "https://netfilter.org/projects/nftables/files/${pname}-${version}.tar.xz";
+    hash = "sha256-pvvwYNjU//ABUXorlPNWu0Nmv78Lo2Y2b50nzDjKpY8=";
+  };
+
+  patches = [
+    (fetchurl {
+      name = "musl.patch";
+      url = "https://lore.kernel.org/netfilter-devel/20241219231001.1166085-2-hi@alyssa.is/raw";
+      hash = "sha256-7vMBIoDWcI/JBInYP5yYWp8BnYbATRfMTxqyZr2L9Sk=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    bison
+    flex
+    asciidoc
+    docbook_xml_dtd_45
+    docbook_xsl
+    findXMLCatalogs
+    libxslt
+  ]
+  ++ lib.optional stdenv.hostPlatform.isStatic ncurses;
+
+  buildInputs = [
+    libmnl
+    libnftnl
+    libpcap
+    gmp
+    jansson
+  ]
+  ++ lib.optional withCli libedit
+  ++ lib.optional withXtables iptables;
+
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-lncursesw";
+
+  configureFlags = [
+    "--with-json"
+    (lib.withFeatureAs withCli "cli" "editline")
+  ]
+  ++ lib.optional (!withDebugSymbols) "--disable-debug"
+  ++ lib.optional withXtables "--with-xtables";
+
+  enableParallelBuilding = true;
+
+  passthru.tests = {
+    inherit (nixosTests) firewall-nftables;
+    nat = { inherit (nixosTests.nat.nftables) firewall standalone; };
+  };
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.netfilter.org/nftables";
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Project that aims to replace the existing {ip,ip6,arp,eb}tables framework";
+    homepage = "https://netfilter.org/projects/nftables/";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ izorkin ];
+    mainProgram = "nft";
+  };
+}
diff --git a/pkgs/by-name/nf/nftables/python.nix b/pkgs/by-name/nf/nftables/python.nix
new file mode 100644
index 000000000000..3208d4d88ee0
--- /dev/null
+++ b/pkgs/by-name/nf/nftables/python.nix
@@ -0,0 +1,36 @@
+{
+  buildPythonPackage,
+  setuptools,
+  pkgs,
+}:
+
+let
+  inherit (pkgs) nftables;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "nftables";
+  inherit (nftables) version src;
+  pyproject = true;
+
+  postPatch = ''
+    substituteInPlace "src/nftables.py" \
+      --replace-fail 'NFTABLES_VERSION = "0.1"' 'NFTABLES_VERSION = "${finalAttrs.version}"' \
+      --replace-fail "libnftables.so.1" "${nftables}/lib/libnftables.so.1"
+  '';
+
+  setSourceRoot = "sourceRoot=$(echo */py)";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "nftables" ];
+
+  meta = {
+    inherit (nftables.meta)
+      description
+      homepage
+      license
+      platforms
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
deleted file mode 100644
index 6ba71a0b4b8b..000000000000
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  bison,
-  flex,
-  asciidoc,
-  libxslt,
-  findXMLCatalogs,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  libmnl,
-  libnftnl,
-  libpcap,
-  gmp,
-  jansson,
-  autoreconfHook,
-  withDebugSymbols ? false,
-  withCli ? true,
-  libedit,
-  withXtables ? true,
-  iptables,
-  nixosTests,
-  gitUpdater,
-  ncurses,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.1.7";
-  pname = "nftables";
-
-  src = fetchurl {
-    url = "https://netfilter.org/projects/nftables/files/${pname}-${version}.tar.xz";
-    hash = "sha256-pvvwYNjU//ABUXorlPNWu0Nmv78Lo2Y2b50nzDjKpY8=";
-  };
-
-  patches = [
-    (fetchurl {
-      name = "musl.patch";
-      url = "https://lore.kernel.org/netfilter-devel/20241219231001.1166085-2-hi@alyssa.is/raw";
-      hash = "sha256-7vMBIoDWcI/JBInYP5yYWp8BnYbATRfMTxqyZr2L9Sk=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    bison
-    flex
-    asciidoc
-    docbook_xml_dtd_45
-    docbook_xsl
-    findXMLCatalogs
-    libxslt
-  ]
-  ++ lib.optional stdenv.hostPlatform.isStatic ncurses;
-
-  buildInputs = [
-    libmnl
-    libnftnl
-    libpcap
-    gmp
-    jansson
-  ]
-  ++ lib.optional withCli libedit
-  ++ lib.optional withXtables iptables;
-
-  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-lncursesw";
-
-  configureFlags = [
-    "--with-json"
-    (lib.withFeatureAs withCli "cli" "editline")
-  ]
-  ++ lib.optional (!withDebugSymbols) "--disable-debug"
-  ++ lib.optional withXtables "--with-xtables";
-
-  enableParallelBuilding = true;
-
-  passthru.tests = {
-    inherit (nixosTests) firewall-nftables;
-    nat = { inherit (nixosTests.nat.nftables) firewall standalone; };
-  };
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.netfilter.org/nftables";
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Project that aims to replace the existing {ip,ip6,arp,eb}tables framework";
-    homepage = "https://netfilter.org/projects/nftables/";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ izorkin ];
-    mainProgram = "nft";
-  };
-}
diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
deleted file mode 100644
index 072fe5730043..000000000000
--- a/pkgs/os-specific/linux/nftables/python.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildPythonPackage,
-  setuptools,
-  nftables,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "nftables";
-  inherit (nftables) version src;
-  pyproject = true;
-
-  postPatch = ''
-    substituteInPlace "src/nftables.py" \
-      --replace-fail 'NFTABLES_VERSION = "0.1"' 'NFTABLES_VERSION = "${finalAttrs.version}"' \
-      --replace-fail "libnftables.so.1" "${nftables}/lib/libnftables.so.1"
-  '';
-
-  setSourceRoot = "sourceRoot=$(echo */py)";
-
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "nftables" ];
-
-  meta = {
-    inherit (nftables.meta)
-      description
-      homepage
-      license
-      platforms
-      maintainers
-      ;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 979e2f3bd7d1..f0e0989f2ed5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7430,8 +7430,6 @@ with pkgs;
     else
       unixtools.net-tools;
 
-  nftables = callPackage ../os-specific/linux/nftables { };
-
   open-vm-tools-headless = open-vm-tools.override { withX = false; };
 
   pam =
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eab2f0ed2098..efba6508b677 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12188,7 +12188,7 @@ self: super: with self; {
 
   nfcpy = callPackage ../development/python-modules/nfcpy { };
 
-  nftables = callPackage ../os-specific/linux/nftables/python.nix { inherit (pkgs) nftables; };
+  nftables = callPackage ../by-name/nf/nftables/python.nix { };
 
   ngff-zarr = callPackage ../development/python-modules/ngff-zarr { };
 
