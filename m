From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cqrlog: drop
Date: Tue, 02 Dec 2025 23:37:31 +0000
Message-ID: <467307.patch.5c88b85fd443@nixpkgs.nixlore.dev>
In-Reply-To: <467307@nixpkgs.nixlore.dev>
References: <467307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467307/commits/5c88b85fd4439a6feaf89744849c9e4b5a66b832
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/cqrlog/default.nix    | 109 ------------------
 .../cqrlog/fix-makefile-lazarusdir.patch      |  13 ---
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   4 -
 4 files changed, 1 insertion(+), 126 deletions(-)
 delete mode 100644 pkgs/applications/radio/cqrlog/default.nix
 delete mode 100644 pkgs/applications/radio/cqrlog/fix-makefile-lazarusdir.patch

diff --git a/pkgs/applications/radio/cqrlog/default.nix b/pkgs/applications/radio/cqrlog/default.nix
deleted file mode 100644
index e17ee3fa221f..000000000000
--- a/pkgs/applications/radio/cqrlog/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fpc,
-  lazarus,
-  atk,
-  cairo,
-  gdk-pixbuf,
-  glib,
-  gtk2-x11,
-  libX11,
-  pango,
-  hamlib,
-  mariadb,
-  tqsl,
-  xdg-utils,
-  xplanet,
-  autoPatchelfHook,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cqrlog";
-  version = "2.5.2";
-
-  src = fetchFromGitHub {
-    owner = "ok2cqr";
-    repo = "cqrlog";
-    rev = "v${version}";
-    sha256 = "0zzcg0bl6mq4wfifj998x9x09w8sigbh46synpqx034fpr0swyhb";
-  };
-
-  # Adds the possibility to change the lazarus directory,
-  # otherwise, we would get error : "directory lcl not found"
-  patches = [ ./fix-makefile-lazarusdir.patch ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace @Lazarusdir@ "${lazarus}/share/lazarus" \
-      --replace /usr ""
-    substituteInPlace src/fTRXControl.pas \
-      --replace "/usr/bin/rigctld" "${hamlib}/bin/rigctld"
-    substituteInPlace src/fCallAttachment.pas \
-      --replace "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open"
-    substituteInPlace src/fRotControl.pas \
-      --replace "/usr/bin/rotctld" "${hamlib}/bin/rotctld"
-    substituteInPlace src/fPreferences.pas \
-      --replace "/usr/bin/rigctld" "${hamlib}/bin/rigctld" \
-      --replace "/usr/bin/rotctld" "${hamlib}/bin/rotctld" \
-      --replace "/usr/bin/xplanet" "${xplanet}/bin/xplanet"
-    substituteInPlace src/fLoTWExport.pas \
-      --replace "/usr/bin/tqsl" "${tqsl}/bin/tqsl"
-    substituteInPlace src/dUtils.pas \
-      --replace "/usr/bin/xplanet" "${xplanet}/bin/xplanet" \
-      --replace "/usr/bin/rigctld" "${hamlib}/bin/rigctld"
-    # Order is important
-    substituteInPlace src/dData.pas \
-      --replace "/usr/bin/mysqld_safe" "${mariadb}/bin/mysqld_safe" \
-      --replace "/usr/bin/mysqld" "${mariadb}/bin/mysqld"
-
-    # To be fail when I need to patch a new hardcoded binary
-    ! grep -C src -RC0 "/usr"
-  '';
-
-  nativeBuildInputs = [
-    lazarus
-    fpc
-    autoPatchelfHook
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    atk
-    cairo
-    gdk-pixbuf
-    glib
-    gtk2-x11
-    libX11
-    pango
-  ];
-  propagatedBuildInputs = [
-    hamlib
-    mariadb
-    tqsl
-    xdg-utils
-    xplanet
-  ];
-
-  makeFlags = [
-    "FPC=fpc"
-    "PP=fpc"
-    "DESTDIR=$(out)"
-  ];
-
-  postFixup = ''
-    libmysqlclient=$(find "${mariadb.client}/lib" -name "libmysqlclient.so" | tail -n1)
-    patchelf --add-needed "libmysqlclient.so" \
-             --add-rpath "$(dirname "$libmysqlclient")" \
-             "$out/bin/.cqrlog-wrapped"
-  '';
-
-  meta = {
-    description = "Linux logging program for amateur radio operators";
-    mainProgram = "cqrlog";
-    homepage = "https://www.cqrlog.com/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/radio/cqrlog/fix-makefile-lazarusdir.patch b/pkgs/applications/radio/cqrlog/fix-makefile-lazarusdir.patch
deleted file mode 100644
index 9170387966ac..000000000000
--- a/pkgs/applications/radio/cqrlog/fix-makefile-lazarusdir.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-Seulement dans b: logs
-diff --color -ur a/Makefile b/Makefile
---- a/Makefile	2021-02-15 17:07:14.333810200 +0100
-+++ b/Makefile	2021-02-15 17:19:18.599426984 +0100
-@@ -6,7 +6,7 @@
- tmpdir   = /tmp
- 
- cqrlog: src/cqrlog.lpi
--	$(CC) --ws=gtk2 --pcp=$(tmpdir)/.lazarus src/cqrlog.lpi
-+	$(CC) --ws=gtk2 --pcp=$(tmpdir)/.lazarus --lazarusdir=@Lazarusdir@ src/cqrlog.lpi
- 	$(ST) src/cqrlog
- 	gzip tools/cqrlog.1 -c > tools/cqrlog.1.gz
- 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2120a954db73..5d5b73eb9e32 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -500,6 +500,7 @@ mapAliases {
   cotton = throw "'cotton' has been removed since it is vulnerable to CVE-2025-62518 and upstream is unmaintained"; # Added 2025-10-26
   cpp-ipfs-api = throw "'cpp-ipfs-api' has been renamed to/replaced by 'cpp-ipfs-http-client'"; # Converted to throw 2025-10-27
   cpr = warnAlias "'cpr' has been renamed to/replaced by 'libcpr'" libcpr; # Added 2025-11-17
+  cqrlog = throw "'cqrlog' was removed due to lack of maintenance and relying on gtk2"; # Added 2025-12-02
   crabfit-api = throw "'crabfit-api' has been removed because it is unmaintained upstream and insecure."; # Added 2025-11-29
   crabfit-frontend = throw "'crabfit-frontend' has been removed because it is unmaintained upstream and it is to be used with 'crabfit-api', which is insecure."; # Added 2025-11-29
   create-cycle-app = throw "'create-cycle-app' has been removed because it is unmaintained and has issues installing with recent nodejs versions."; # Added 2025-11-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d15b03b412c3..13ce3260d34a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9982,10 +9982,6 @@ with pkgs;
   cudatext-gtk = callPackage ../applications/editors/cudatext { widgetset = "gtk2"; };
   cudatext = cudatext-qt;
 
-  cqrlog = callPackage ../applications/radio/cqrlog {
-    hamlib = hamlib_4;
-  };
-
   darcs = haskell.lib.compose.disableCabalFlag "library" (
     haskell.lib.compose.justStaticExecutables haskellPackages.darcs
   );
