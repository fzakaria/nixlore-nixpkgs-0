From: "Chris Hodapp" <chris@hodapp.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update from old 'pev' to latest 'readpe'
Date: Sat, 25 Oct 2025 22:31:47 +0000
Message-ID: <455657.patch.c907edd80c89@nixpkgs.nixlore.dev>
In-Reply-To: <455657@nixpkgs.nixlore.dev>
References: <455657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455657/commits/c907edd80c89bb517a352ef6eb5e8b93c8fc9230
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream 'pev' project shifted to a new maintainer who rename the
project to 'readpe', after its primary command. While releases continue
to be published to the same Sourceforge page,
https://pev.sourceforge.io/, the source code now lives at
https://github.com/mentebinaria/readpe. There is also an explanation of
the project situation in the README there.
---
 doc/release-notes/rl-2511.section.md |  2 ++
 pkgs/by-name/pe/pev/package.nix      | 35 --------------------------
 pkgs/by-name/re/readpe/package.nix   | 37 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  1 +
 4 files changed, 40 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/pe/pev/package.nix
 create mode 100644 pkgs/by-name/re/readpe/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index ddb0f3a36b34..76414292bc56 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -348,6 +348,8 @@
 
 - `plasma6`: Fixed the `ksycoca` cache not being re-built when `$XDG_CACHE_HOME` is set to something that isn't `$HOME/.cache`.
 
+- The `pev` package has been updated and renamed to `readpe` to align with the renaming of the upstream project. The names of binaries in the renamed package should be the same. A deprecated alias has been provided for compatibility.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/pe/pev/package.nix b/pkgs/by-name/pe/pev/package.nix
deleted file mode 100644
index 030c5958abea..000000000000
--- a/pkgs/by-name/pe/pev/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  openssl,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "pev";
-  version = "0-unstable-2020-05-23";
-
-  src = fetchFromGitHub {
-    owner = "merces";
-    repo = "pev";
-    rev = "beec2b4f09585fea919ed41ce466dee06be0b6bf";
-    hash = "sha256-HrMbk9YbuqkoBBM7+rfXpqVEnd1rDl2rMePdcfU1WDg=";
-    fetchSubmodules = true;
-  };
-
-  buildInputs = [ openssl ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = [ "prefix=$(out)" ];
-
-  installFlags = [ "prefix=$(out)" ];
-
-  meta = with lib; {
-    description = "Full-featured, open source, multiplatform command line toolkit to work with PE (Portable Executables) binaries";
-    homepage = "https://pev.sourceforge.net/";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ jeschli ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/re/readpe/package.nix b/pkgs/by-name/re/readpe/package.nix
new file mode 100644
index 000000000000..3fbf78810f29
--- /dev/null
+++ b/pkgs/by-name/re/readpe/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  openssl,
+  fetchFromGitHub,
+}:
+let
+  version = "0.85.1";
+in
+stdenv.mkDerivation {
+  pname = "readpe";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "mentebinaria";
+    repo = "readpe";
+    rev = version;
+    hash = "sha256-e9omL/HSlzBkJSUnjw271hmXGhasZlWw9X8P8ohoRi0=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ openssl ];
+
+  enableParallelBuilding = true;
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    description = "Full-featured, open source, multiplatform command line toolkit to work with PE (Portable Executables) binaries";
+    homepage = "https://pev.sourceforge.net/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ jeschli ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09c9e0d8900a..3f9452f100b4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1167,6 +1167,7 @@ mapAliases {
   percona-xtrabackup_innovation = throw "'percona-xtrabackup_innovation' has been renamed to/replaced by 'percona-xtrabackup'"; # Converted to throw 2025-10-27
   percona-xtrabackup_lts = throw "'percona-xtrabackup_lts' has been renamed to/replaced by 'percona-xtrabackup'"; # Converted to throw 2025-10-27
   peruse = throw "'peruse' has been removed as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
+  pev = lib.warnOnInstantiate "'pev' has been renamed to 'readpe' to reflect renaming of the upstream project" readpe; # Added 2025-10-25
   pg_cron = throw "'pg_cron' has been removed. Use 'postgresqlPackages.pg_cron' instead."; # Added 2025-07-19
   pg_hll = throw "'pg_hll' has been removed. Use 'postgresqlPackages.pg_hll' instead."; # Added 2025-07-19
   pg_repack = throw "'pg_repack' has been removed. Use 'postgresqlPackages.pg_repack' instead."; # Added 2025-07-19
