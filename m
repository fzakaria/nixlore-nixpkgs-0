From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/31] httrack: move to by-name
Date: Thu, 21 Aug 2025 08:34:03 +0000
Message-ID: <435514.patch.6a3e97bfb6a2@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/6a3e97bfb6a26112aa91932c8bc2ea5a44600570
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httrack/package.nix   | 33 +++++++++++++++++++++++++++
 pkgs/tools/backup/httrack/default.nix | 33 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/ht/httrack/package.nix
 delete mode 100644 pkgs/tools/backup/httrack/default.nix

diff --git a/pkgs/by-name/ht/httrack/package.nix b/pkgs/by-name/ht/httrack/package.nix
new file mode 100644
index 000000000000..9187f6ce5157
--- /dev/null
+++ b/pkgs/by-name/ht/httrack/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  zlib,
+  openssl,
+  libiconv,
+}:
+
+stdenv.mkDerivation rec {
+  version = "3.49.2";
+  pname = "httrack";
+
+  src = fetchurl {
+    url = "https://mirror.httrack.com/httrack-${version}.tar.gz";
+    sha256 = "09a0gm67nml86qby1k1gh7rdxamnrnzwr6l9r5iiq94favjs0xrl";
+  };
+
+  buildInputs = [
+    libiconv
+    openssl
+    zlib
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Easy-to-use offline browser / website mirroring utility";
+    homepage = "http://www.httrack.com";
+    license = licenses.gpl3;
+    platforms = with platforms; unix;
+  };
+}
diff --git a/pkgs/tools/backup/httrack/default.nix b/pkgs/tools/backup/httrack/default.nix
deleted file mode 100644
index 9187f6ce5157..000000000000
--- a/pkgs/tools/backup/httrack/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  zlib,
-  openssl,
-  libiconv,
-}:
-
-stdenv.mkDerivation rec {
-  version = "3.49.2";
-  pname = "httrack";
-
-  src = fetchurl {
-    url = "https://mirror.httrack.com/httrack-${version}.tar.gz";
-    sha256 = "09a0gm67nml86qby1k1gh7rdxamnrnzwr6l9r5iiq94favjs0xrl";
-  };
-
-  buildInputs = [
-    libiconv
-    openssl
-    zlib
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Easy-to-use offline browser / website mirroring utility";
-    homepage = "http://www.httrack.com";
-    license = licenses.gpl3;
-    platforms = with platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a17d56e1c818..98ed236eb204 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15887,8 +15887,6 @@ with pkgs;
 
   dartHooks = callPackage ../build-support/dart/build-dart-application/hooks { };
 
-  httrack = callPackage ../tools/backup/httrack { };
-
   httraqt = libsForQt5.callPackage ../tools/backup/httrack/qt.nix { };
 
   # Overriding does not work when using callPackage on discord using import instead. (https://github.com/NixOS/nixpkgs/pull/179906)
