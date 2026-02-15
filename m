From: "Alba Mendez" <me@alba.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] readpe: rename from pev
Date: Sun, 15 Feb 2026 18:14:14 +0000
Message-ID: <490775.patch.d0010a01fc6e@nixpkgs.nixlore.dev>
In-Reply-To: <490775@nixpkgs.nixlore.dev>
References: <490775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490775/commits/d0010a01fc6eb4ac41113771e0e182fba80f0064
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

other distros have already mirrored the rename done by upstream; we should do the same
---
 pkgs/by-name/pe/pev/package.nix    | 35 ------------------------------
 pkgs/by-name/re/readpe/package.nix | 35 ++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix         |  1 +
 3 files changed, 36 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/pe/pev/package.nix
 create mode 100644 pkgs/by-name/re/readpe/package.nix

diff --git a/pkgs/by-name/pe/pev/package.nix b/pkgs/by-name/pe/pev/package.nix
deleted file mode 100644
index c5e12ba2e161..000000000000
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
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pev";
-  version = "0.85.1";
-
-  src = fetchFromGitHub {
-    owner = "mentebinaria";
-    repo = "readpe";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-e9omL/HSlzBkJSUnjw271hmXGhasZlWw9X8P8ohoRi0=";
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
-  meta = {
-    description = "Full-featured, open source, multiplatform command line toolkit to work with PE (Portable Executables) binaries";
-    homepage = "https://pev.sourceforge.io/";
-    license = lib.licenses.gpl2;
-    mainProgram = "readpe";
-    maintainers = with lib.maintainers; [ jeschli ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/re/readpe/package.nix b/pkgs/by-name/re/readpe/package.nix
new file mode 100644
index 000000000000..57d883aae316
--- /dev/null
+++ b/pkgs/by-name/re/readpe/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  openssl,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "readpe";
+  version = "0.85.1";
+
+  src = fetchFromGitHub {
+    owner = "mentebinaria";
+    repo = "readpe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e9omL/HSlzBkJSUnjw271hmXGhasZlWw9X8P8ohoRi0=";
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
+  meta = {
+    description = "Full-featured, open source, multiplatform command line toolkit to work with PE (Portable Executables) binaries";
+    homepage = "https://pev.sourceforge.io/";
+    license = lib.licenses.gpl2;
+    mainProgram = "readpe";
+    maintainers = with lib.maintainers; [ jeschli ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ea0765fc7464..8bfe9e7e3ebd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1596,6 +1596,7 @@ mapAliases {
   percona-xtrabackup_lts = throw "'percona-xtrabackup_lts' has been renamed to/replaced by 'percona-xtrabackup'"; # Converted to throw 2025-10-27
   peruse = throw "'peruse' has been removed as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   petrifoo = throw "'petrifoo' was remove due to lack of maintenance and relying on gtk2"; # Added 2025-12-02
+  pev = warnAlias "'pev' has been renamed to 'readpe' in both upstream and Nixpkgs" readpe; # Added 2026-02-15
   pfstools = throw "'pfstools' was removed because it was broken and depends on an old version of ImageMagick"; # added 2026-02-26
   pg_cron = throw "'pg_cron' has been removed. Use 'postgresqlPackages.pg_cron' instead."; # Added 2025-07-19
   pg_hll = throw "'pg_hll' has been removed. Use 'postgresqlPackages.pg_hll' instead."; # Added 2025-07-19
