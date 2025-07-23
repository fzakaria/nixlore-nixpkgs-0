From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libmaa: init at 1.3.2
Date: Wed, 23 Jul 2025 00:55:10 +0000
Message-ID: <427615.patch.79e7b2a73b41@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615/commits/79e7b2a73b417abc80f69f173336039d1512d704
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted and version updated as part of #427615 change requests;

    https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2231622802

Version `1.5.1` as of date on this commit, 2025-07-25, seems the latest
`libmaa` package update around 2024-11-16 on SourceForge;

    https://sourceforge.net/projects/dict/

...  However, that fails to build due to upstream Makefile missing a
separator on line 8 so this patch set is rename/move only.

Due diligence steps preformed to mitigate breaking `dict`/`dictd` package;

- Hunt for `libmaa` references;
   ```bash
   find {pkgs,nixos} -type f -iname '*.nix' -exec grep -nHE 'libmaa' {} \;
   ```
- Hunt for `dict(d)?` references;
   ```bash
   find {pkgs,nixos} -type f -iname '*.nix' -exec grep -nHE '\s?dictd?\s+=' {} \;
   ```
---
 pkgs/by-name/li/libmaa/package.nix | 28 ++++++++++++++++++++++++++++
 pkgs/servers/dict/libmaa.nix       | 28 ----------------------------
 pkgs/top-level/all-packages.nix    |  1 -
 3 files changed, 28 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/li/libmaa/package.nix
 delete mode 100644 pkgs/servers/dict/libmaa.nix

diff --git a/pkgs/by-name/li/libmaa/package.nix b/pkgs/by-name/li/libmaa/package.nix
new file mode 100644
index 000000000000..b9deb77368d7
--- /dev/null
+++ b/pkgs/by-name/li/libmaa/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libtool,
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.3.2";
+  pname = "libmaa";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/dict/libmaa-${version}.tar.gz";
+    sha256 = "1idi4c30pi79g5qfl7rr9s17krbjbg93bi8f2qrbsdlh78ga19ar";
+  };
+
+  buildInputs = [ libtool ];
+  # configureFlags = [ "--datadir=/run/current-system/share/dictd" ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-truncation";
+
+  meta = with lib; {
+    description = "Provides many low-level data structures which are helpful for writing compilers";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/dict/libmaa.nix b/pkgs/servers/dict/libmaa.nix
deleted file mode 100644
index b9deb77368d7..000000000000
--- a/pkgs/servers/dict/libmaa.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libtool,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.3.2";
-  pname = "libmaa";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/dict/libmaa-${version}.tar.gz";
-    sha256 = "1idi4c30pi79g5qfl7rr9s17krbjbg93bi8f2qrbsdlh78ga19ar";
-  };
-
-  buildInputs = [ libtool ];
-  # configureFlags = [ "--datadir=/run/current-system/share/dictd" ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-truncation";
-
-  meta = with lib; {
-    description = "Provides many low-level data structures which are helpful for writing compilers";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a5a98488650..83466dcbbc66 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10214,7 +10214,6 @@ with pkgs;
 
   dict = callPackage ../servers/dict {
     flex = flex_2_5_35;
-    libmaa = callPackage ../servers/dict/libmaa.nix { };
   };
 
   dictdDBs = recurseIntoAttrs (callPackages ../servers/dict/dictd-db.nix { });
