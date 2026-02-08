From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ircd-hybrid: rename from ircdHybrid
Date: Sun, 08 Feb 2026 11:59:06 +0000
Message-ID: <488293.patch.4aa3e87b6a45@nixpkgs.nixlore.dev>
In-Reply-To: <488293@nixpkgs.nixlore.dev>
References: <488293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488293/commits/4aa3e87b6a452bb2d04a7a58f8cba7927a71a521
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream package is called ircd-hybrid
---
 .../networking/ircd-hybrid/control.in         |  2 +-
 .../networking/ircd-hybrid/default.nix        |  2 +-
 pkgs/by-name/ir/ircd-hybrid/package.nix       | 38 +++++++++++++++++++
 pkgs/by-name/ir/ircdHybrid/package.nix        | 38 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 41 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/ir/ircd-hybrid/package.nix
 delete mode 100644 pkgs/by-name/ir/ircdHybrid/package.nix

diff --git a/nixos/modules/services/networking/ircd-hybrid/control.in b/nixos/modules/services/networking/ircd-hybrid/control.in
index 13299bf897cc..df3bda46b29b 100644
--- a/nixos/modules/services/networking/ircd-hybrid/control.in
+++ b/nixos/modules/services/networking/ircd-hybrid/control.in
@@ -17,7 +17,7 @@ if test "$1" = "start"; then
 	chown ircd: /home/ircd
 	cd /home/ircd
     env - HOME=/homeless-shelter $extraEnv \
-        @su@/bin/su ircd --shell=/bin/sh -c ' @ircdHybrid@/bin/ircd -configfile @out@/conf/ircd.conf </dev/null -logfile /home/ircd/ircd.log' 2>&1 >/var/log/ircd-hybrid.out
+        @su@/bin/su ircd --shell=/bin/sh -c ' @ircd-hybrid@/bin/ircd -configfile @out@/conf/ircd.conf </dev/null -logfile /home/ircd/ircd.log' 2>&1 >/var/log/ircd-hybrid.out
 	fi;
 fi
 
diff --git a/nixos/modules/services/networking/ircd-hybrid/default.nix b/nixos/modules/services/networking/ircd-hybrid/default.nix
index 95e19636edaf..3626e4be1e1b 100644
--- a/nixos/modules/services/networking/ircd-hybrid/default.nix
+++ b/nixos/modules/services/networking/ircd-hybrid/default.nix
@@ -22,7 +22,7 @@ let
       ./ircd.conf
     ];
     inherit (pkgs)
-      ircdHybrid
+      ircd-hybrid
       coreutils
       su
       iproute2
diff --git a/pkgs/by-name/ir/ircd-hybrid/package.nix b/pkgs/by-name/ir/ircd-hybrid/package.nix
new file mode 100644
index 000000000000..4d608618a122
--- /dev/null
+++ b/pkgs/by-name/ir/ircd-hybrid/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openssl,
+  zlib,
+  libxcrypt,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ircd-hybrid";
+  version = "8.2.46";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/ircd-hybrid/ircd-hybrid-${finalAttrs.version}.tgz";
+    sha256 = "sha256-pdXI8YiPqC+97XoxNFb1plm4cfLOB+b/getajXPzx0s=";
+  };
+
+  buildInputs = [
+    openssl
+    zlib
+    libxcrypt
+  ];
+
+  configureFlags = [
+    "--with-nicklen=100"
+    "--with-topiclen=360"
+    "--enable-openssl=${openssl.dev}"
+  ];
+
+  postInstall = "echo postinstall; mkdir -p \${out}/ ; rm -rf \${out}/logs ; ln -s /home/ircd \${out}/logs;";
+
+  meta = {
+    description = "IPv6-capable IRC server";
+    platforms = lib.platforms.unix;
+    homepage = "https://www.ircd-hybrid.org/";
+  };
+})
diff --git a/pkgs/by-name/ir/ircdHybrid/package.nix b/pkgs/by-name/ir/ircdHybrid/package.nix
deleted file mode 100644
index 4d608618a122..000000000000
--- a/pkgs/by-name/ir/ircdHybrid/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  openssl,
-  zlib,
-  libxcrypt,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ircd-hybrid";
-  version = "8.2.46";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/ircd-hybrid/ircd-hybrid-${finalAttrs.version}.tgz";
-    sha256 = "sha256-pdXI8YiPqC+97XoxNFb1plm4cfLOB+b/getajXPzx0s=";
-  };
-
-  buildInputs = [
-    openssl
-    zlib
-    libxcrypt
-  ];
-
-  configureFlags = [
-    "--with-nicklen=100"
-    "--with-topiclen=360"
-    "--enable-openssl=${openssl.dev}"
-  ];
-
-  postInstall = "echo postinstall; mkdir -p \${out}/ ; rm -rf \${out}/logs ; ln -s /home/ircd \${out}/logs;";
-
-  meta = {
-    description = "IPv6-capable IRC server";
-    platforms = lib.platforms.unix;
-    homepage = "https://www.ircd-hybrid.org/";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..96d99fc81836 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -880,6 +880,7 @@ mapAliases {
   ipfs-migrator-all-fs-repo-migrations = throw "'ipfs-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
   ipfs-migrator-unwrapped = throw "'ipfs-migrator-unwrapped' has been renamed to/replaced by 'kubo-migrator-unwrapped'"; # Converted to throw 2025-10-27
   ir.lv2 = ir-lv2; # Added 2025-09-37
+  ircdHybrid = warnAlias "'ircdHybrid' has been renamed to 'ircd-hybrid'" ircd-hybrid; # Added 2026-02-08
   iroh = throw "iroh has been split into iroh-dns-server and iroh-relay"; # Added 2025-11-06
   isl_0_24 = throw "isl_0_24 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-10-18
   iso-flags-png-320x420 = throw "'iso-flags-png-320x420' has been renamed to/replaced by 'iso-flags-png-320x240'"; # Converted to throw 2025-10-27
