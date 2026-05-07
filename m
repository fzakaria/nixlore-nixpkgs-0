From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libchipcard: migrate to by-name
Date: Thu, 07 May 2026 15:13:26 +0000
Message-ID: <517721.patch.df315478d505@nixpkgs.nixlore.dev>
In-Reply-To: <517721@nixpkgs.nixlore.dev>
References: <517721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721/commits/df315478d505a121619ce59e3ad023ebbc1c4825
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchipcard/package.nix       | 38 ++++++++++++++++++
 .../libraries/aqbanking/libchipcard.nix       | 40 -------------------
 .../libraries/aqbanking/sources.nix           |  7 ----
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 38 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/li/libchipcard/package.nix
 delete mode 100644 pkgs/development/libraries/aqbanking/libchipcard.nix

diff --git a/pkgs/by-name/li/libchipcard/package.nix b/pkgs/by-name/li/libchipcard/package.nix
new file mode 100644
index 000000000000..b934f4c67f14
--- /dev/null
+++ b/pkgs/by-name/li/libchipcard/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gwenhywfar,
+  pcsclite,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libchipcard";
+  version = "5.1.6";
+  releaseId = "382";
+
+  src = fetchurl {
+    url = "https://www.aquamaniac.de/rdm/attachments/download/${releaseId}/libchipcard-${version}.tar.gz";
+    hash = "sha256-bAf1J0F/dWIHT5kBLaTRHrTbr9M/SeZrRCzNbjuM/SA=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gwenhywfar
+    pcsclite
+    zlib
+  ];
+
+  makeFlags = [ "crypttokenplugindir=$(out)/lib/gwenhywfar/plugins/ct" ];
+
+  meta = {
+    description = "Library for access to chipcards";
+    homepage = "https://www.aquamaniac.de/rdm/projects/libchipcard";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ aszlig ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/aqbanking/libchipcard.nix b/pkgs/development/libraries/aqbanking/libchipcard.nix
deleted file mode 100644
index 9796a3b442a0..000000000000
--- a/pkgs/development/libraries/aqbanking/libchipcard.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gwenhywfar,
-  pcsclite,
-  zlib,
-}:
-
-let
-  inherit ((import ./sources.nix).libchipcard) hash releaseId version;
-in
-stdenv.mkDerivation rec {
-  pname = "libchipcard";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://www.aquamaniac.de/rdm/attachments/download/${releaseId}/libchipcard-${version}.tar.gz";
-    inherit hash;
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    gwenhywfar
-    pcsclite
-    zlib
-  ];
-
-  makeFlags = [ "crypttokenplugindir=$(out)/lib/gwenhywfar/plugins/ct" ];
-
-  meta = {
-    description = "Library for access to chipcards";
-    homepage = "https://www.aquamaniac.de/rdm/projects/libchipcard";
-    license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ aszlig ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/aqbanking/sources.nix b/pkgs/development/libraries/aqbanking/sources.nix
index e8d55dc5fbf8..8e2538c75fe3 100644
--- a/pkgs/development/libraries/aqbanking/sources.nix
+++ b/pkgs/development/libraries/aqbanking/sources.nix
@@ -1,11 +1,4 @@
 {
-  # https://www.aquamaniac.de/rdm/projects/libchipcard/files
-  libchipcard = {
-    version = "5.1.6";
-    hash = "sha256-bAf1J0F/dWIHT5kBLaTRHrTbr9M/SeZrRCzNbjuM/SA=";
-    releaseId = "382";
-  };
-
   # https://www.aquamaniac.de/rdm/projects/aqbanking/files
   aqbanking = {
     version = "6.9.1";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da94d5464054..d1070aabfb73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6492,8 +6492,6 @@ with pkgs;
 
   libchamplain_libsoup3 = libchamplain.override { withLibsoup3 = true; };
 
-  libchipcard = callPackage ../development/libraries/aqbanking/libchipcard.nix { };
-
   libdbi-drivers-base = libdbi-drivers.override {
     withMysql = false;
     withSqlite = false;
