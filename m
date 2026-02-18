From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] leafnode{,1}: move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:44 +0000
Message-ID: <491903.patch.f951cde79f51@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/f951cde79f51feea19c8f91f91ac50998360815d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/le/leafnode/package.nix   | 48 ++++++++++++++++++++++++++
 pkgs/by-name/le/leafnode1/package.nix  | 30 ++++++++++++++++
 pkgs/servers/news/leafnode/1.nix       | 30 ----------------
 pkgs/servers/news/leafnode/default.nix | 48 --------------------------
 pkgs/top-level/all-packages.nix        |  4 ---
 5 files changed, 78 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/le/leafnode/package.nix
 create mode 100644 pkgs/by-name/le/leafnode1/package.nix
 delete mode 100644 pkgs/servers/news/leafnode/1.nix
 delete mode 100644 pkgs/servers/news/leafnode/default.nix

diff --git a/pkgs/by-name/le/leafnode/package.nix b/pkgs/by-name/le/leafnode/package.nix
new file mode 100644
index 000000000000..312b567d49ad
--- /dev/null
+++ b/pkgs/by-name/le/leafnode/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pcre,
+  libxcrypt,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "leafnode";
+  version = "2.0.0.alpha20140727b";
+
+  src = fetchurl {
+    url = "http://krusty.dt.e-technik.tu-dortmund.de/~ma/leafnode/beta/leafnode-${finalAttrs.version}.tar.bz2";
+    sha256 = "sha256-NOuiy7uHG3JMjV3UAtHDWK6yG6QmvrVljhVe0NdGEHU=";
+  };
+
+  configureFlags = [ "--enable-runas-user=nobody" ];
+
+  prePatch = ''
+    substituteInPlace Makefile.in --replace 02770 0770
+  '';
+
+  # configure uses id to check environment; we don't want this check
+  preConfigure = ''
+    sed -re 's/^ID[=].*/ID="echo whatever"/' -i configure
+  '';
+
+  # The is_validfqdn is far too restrictive, and only allows
+  # Internet-facing servers to run.  In order to run leafnode via
+  # localhost only, we need to disable this check.
+  postConfigure = ''
+    sed -i validatefqdn.c -e 's/int is_validfqdn(const char \*f) {/int is_validfqdn(const char *f) { return 1;/;'
+  '';
+
+  buildInputs = [
+    pcre
+    libxcrypt
+  ];
+
+  meta = {
+    homepage = "https://leafnode.sourceforge.io/index.shtml";
+    description = "Implementation of a store & forward NNTP proxy, under development";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/le/leafnode1/package.nix b/pkgs/by-name/le/leafnode1/package.nix
new file mode 100644
index 000000000000..87c69dc6c234
--- /dev/null
+++ b/pkgs/by-name/le/leafnode1/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pcre2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "leafnode";
+  version = "1.12.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/leafnode/leafnode/${finalAttrs.version}/leafnode-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-tGfOcyH2F6IeglfY00u199eKusnn6HeqD7or3Oz3ed4=";
+  };
+
+  configureFlags = [
+    "--with-ipv6"
+  ];
+
+  buildInputs = [ pcre2 ];
+
+  meta = {
+    homepage = "https://leafnode.sourceforge.io/index.shtml";
+    description = "Implementation of a store & forward NNTP proxy, stable release";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/servers/news/leafnode/1.nix b/pkgs/servers/news/leafnode/1.nix
deleted file mode 100644
index 87c69dc6c234..000000000000
--- a/pkgs/servers/news/leafnode/1.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pcre2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "leafnode";
-  version = "1.12.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/leafnode/leafnode/${finalAttrs.version}/leafnode-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-tGfOcyH2F6IeglfY00u199eKusnn6HeqD7or3Oz3ed4=";
-  };
-
-  configureFlags = [
-    "--with-ipv6"
-  ];
-
-  buildInputs = [ pcre2 ];
-
-  meta = {
-    homepage = "https://leafnode.sourceforge.io/index.shtml";
-    description = "Implementation of a store & forward NNTP proxy, stable release";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/servers/news/leafnode/default.nix b/pkgs/servers/news/leafnode/default.nix
deleted file mode 100644
index 312b567d49ad..000000000000
--- a/pkgs/servers/news/leafnode/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pcre,
-  libxcrypt,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "leafnode";
-  version = "2.0.0.alpha20140727b";
-
-  src = fetchurl {
-    url = "http://krusty.dt.e-technik.tu-dortmund.de/~ma/leafnode/beta/leafnode-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-NOuiy7uHG3JMjV3UAtHDWK6yG6QmvrVljhVe0NdGEHU=";
-  };
-
-  configureFlags = [ "--enable-runas-user=nobody" ];
-
-  prePatch = ''
-    substituteInPlace Makefile.in --replace 02770 0770
-  '';
-
-  # configure uses id to check environment; we don't want this check
-  preConfigure = ''
-    sed -re 's/^ID[=].*/ID="echo whatever"/' -i configure
-  '';
-
-  # The is_validfqdn is far too restrictive, and only allows
-  # Internet-facing servers to run.  In order to run leafnode via
-  # localhost only, we need to disable this check.
-  postConfigure = ''
-    sed -i validatefqdn.c -e 's/int is_validfqdn(const char \*f) {/int is_validfqdn(const char *f) { return 1;/;'
-  '';
-
-  buildInputs = [
-    pcre
-    libxcrypt
-  ];
-
-  meta = {
-    homepage = "https://leafnode.sourceforge.io/index.shtml";
-    description = "Implementation of a store & forward NNTP proxy, under development";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 637de22b5c8a..1e0e53dcd89f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8230,10 +8230,6 @@ with pkgs;
     kanidmWithSecretProvisioning_1_9
     ;
 
-  leafnode = callPackage ../servers/news/leafnode { };
-
-  leafnode1 = callPackage ../servers/news/leafnode/1.nix { };
-
   lemmy-server = callPackage ../servers/web-apps/lemmy/server.nix { };
 
   lemmy-ui = callPackage ../servers/web-apps/lemmy/ui.nix {
