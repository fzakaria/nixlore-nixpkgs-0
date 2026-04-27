From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] sqlar: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:15 +0000
Message-ID: <514031.patch.653e8dfe37e8@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/653e8dfe37e87d87c4e04222e24f3204119a7ae2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlar/package.nix           | 46 +++++++++++++++++++++
 pkgs/development/libraries/sqlite/sqlar.nix | 46 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/sq/sqlar/package.nix
 delete mode 100644 pkgs/development/libraries/sqlite/sqlar.nix

diff --git a/pkgs/by-name/sq/sqlar/package.nix b/pkgs/by-name/sq/sqlar/package.nix
new file mode 100644
index 000000000000..2658a2b5d7f1
--- /dev/null
+++ b/pkgs/by-name/sq/sqlar/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fuse,
+  zlib,
+  withFuse ? true,
+}:
+
+stdenv.mkDerivation {
+  pname = "sqlar";
+  version = "2018-01-07";
+
+  src = fetchurl {
+    url = "https://www.sqlite.org/sqlar/tarball/4824e73896/sqlar-src-4824e73896.tar.gz";
+    sha256 = "09pikkbp93gqypn3da9zi0dzc47jyypkwc9vnmfzhmw7kpyv8nm9";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace 'gcc' '${stdenv.cc.targetPrefix}cc'
+  '';
+
+  buildInputs = [ zlib ] ++ lib.optional withFuse fuse;
+
+  buildFlags = [
+    "CFLAGS=-Wno-error"
+    "sqlar"
+  ]
+  ++ lib.optional withFuse "sqlarfs";
+
+  installPhase = ''
+    install -D -t $out/bin sqlar
+  ''
+  + lib.optionalString withFuse ''
+    install -D -t $out/bin sqlarfs
+  '';
+
+  meta = {
+    homepage = "https://sqlite.org/sqlar";
+    description = "SQLite Archive utilities";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/libraries/sqlite/sqlar.nix b/pkgs/development/libraries/sqlite/sqlar.nix
deleted file mode 100644
index 2658a2b5d7f1..000000000000
--- a/pkgs/development/libraries/sqlite/sqlar.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fuse,
-  zlib,
-  withFuse ? true,
-}:
-
-stdenv.mkDerivation {
-  pname = "sqlar";
-  version = "2018-01-07";
-
-  src = fetchurl {
-    url = "https://www.sqlite.org/sqlar/tarball/4824e73896/sqlar-src-4824e73896.tar.gz";
-    sha256 = "09pikkbp93gqypn3da9zi0dzc47jyypkwc9vnmfzhmw7kpyv8nm9";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace 'gcc' '${stdenv.cc.targetPrefix}cc'
-  '';
-
-  buildInputs = [ zlib ] ++ lib.optional withFuse fuse;
-
-  buildFlags = [
-    "CFLAGS=-Wno-error"
-    "sqlar"
-  ]
-  ++ lib.optional withFuse "sqlarfs";
-
-  installPhase = ''
-    install -D -t $out/bin sqlar
-  ''
-  + lib.optionalString withFuse ''
-    install -D -t $out/bin sqlarfs
-  '';
-
-  meta = {
-    homepage = "https://sqlite.org/sqlar";
-    description = "SQLite Archive utilities";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56b160479db1..4dbb34028b87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7099,8 +7099,6 @@ with pkgs;
     sqlite-rsync
     ;
 
-  sqlar = callPackage ../development/libraries/sqlite/sqlar.nix { };
-
   sqlite-interactive = (sqlite.override { interactive = true; }).bin;
 
   stlink-gui = callPackage ../by-name/st/stlink/package.nix { withGUI = true; };
