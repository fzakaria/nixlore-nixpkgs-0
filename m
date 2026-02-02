From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] sks: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:12 +0000
Message-ID: <486114.patch.fbec39308aec@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/fbec39308aecc74dbc1e4bfcb43f2c6c52a21140
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/sk/sks/adapt-to-nixos.patch | 27 +++++++
 pkgs/by-name/sk/sks/package.nix          | 89 ++++++++++++++++++++++++
 pkgs/servers/sks/adapt-to-nixos.patch    | 27 -------
 pkgs/servers/sks/default.nix             | 89 ------------------------
 pkgs/top-level/all-packages.nix          |  4 --
 5 files changed, 116 insertions(+), 120 deletions(-)
 create mode 100644 pkgs/by-name/sk/sks/adapt-to-nixos.patch
 create mode 100644 pkgs/by-name/sk/sks/package.nix
 delete mode 100644 pkgs/servers/sks/adapt-to-nixos.patch
 delete mode 100644 pkgs/servers/sks/default.nix

diff --git a/pkgs/by-name/sk/sks/adapt-to-nixos.patch b/pkgs/by-name/sk/sks/adapt-to-nixos.patch
new file mode 100644
index 000000000000..b4403e8c7bc7
--- /dev/null
+++ b/pkgs/by-name/sk/sks/adapt-to-nixos.patch
@@ -0,0 +1,27 @@
+--- a/version.ml	2018-09-08 15:56:18.919154257 +0200
++++ b/version.ml	2018-09-08 15:56:07.544028575 +0200
+@@ -24,16 +24,6 @@
+ 
+ let run () =
+   let bdb_version = Bdb.version () in
+-  let dbstats_dir =
+-    let split = Str.regexp_string "." in
+-    let major_minor_string major minor =
+-      sprintf "Further details about the BDB environment can be seen by \
+-	  executing\ndb%s.%s_stat -x in the KDB and Ptree directories\n" major minor
+-    in
+-    match Str.split split bdb_version with
+-    | major :: minor :: _ -> major_minor_string major minor
+-    | [] | _ :: []        -> major_minor_string "X"   "Y"
+-  in
+   printf "SKS version %s%s\n"
+     Common.version Common.version_suffix;
+ 	
+@@ -44,5 +34,6 @@
+          requirement for recon of SKS %s\n"
+       Common.compatible_version_string;
+ 	
+-  printf "%s" dbstats_dir
++  printf "Further details about the BDB environment can be seen by executing\n\
++    db_stat -x in the KDB and PTree directories\n"
+ 
diff --git a/pkgs/by-name/sk/sks/package.nix b/pkgs/by-name/sk/sks/package.nix
new file mode 100644
index 000000000000..75c6fcccd034
--- /dev/null
+++ b/pkgs/by-name/sk/sks/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ocaml-ng,
+  perl,
+  zlib,
+  db,
+  nixosTests,
+}:
+
+let
+  inherit (ocaml-ng.ocamlPackages_4_12)
+    ocaml
+    findlib
+    cryptokit
+    num
+    ;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sks";
+  version = "unstable-2021-02-04";
+
+  src = fetchFromGitHub {
+    owner = "SKS-Keyserver";
+    repo = "sks-keyserver";
+    rev = "c3ba6d5abb525dcb84745245631c410c11c07ec1";
+    sha256 = "0fql07sc69hv6jy7x5svb19977cdsz0p1j8wv53k045a6v7rw1jw";
+  };
+
+  # pkgs.db provides db_stat, not db$major.$minor_stat
+  patches = [
+    ./adapt-to-nixos.patch
+  ];
+
+  outputs = [
+    "out"
+    "webSamples"
+  ];
+
+  nativeBuildInputs = [
+    ocaml
+    findlib
+    perl
+  ];
+  buildInputs = [
+    zlib
+    db
+    cryptokit
+    num
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "MANDIR=$(out)/share/man"
+  ];
+  preConfigure = ''
+    cp Makefile.local.unused Makefile.local
+    sed -i \
+      -e "s:^LIBDB=.*$:LIBDB=-ldb:g" \
+      Makefile.local
+  '';
+
+  preBuild = "make dep";
+
+  doCheck = true;
+  checkPhase = "./sks unit_test";
+
+  # Copy the web examples for the NixOS module
+  postInstall = "cp -R sampleWeb $webSamples";
+
+  passthru.tests.nixos = nixosTests.sks;
+
+  meta = {
+    description = "Easily deployable & decentralized OpenPGP keyserver";
+    longDescription = ''
+      SKS is an OpenPGP keyserver whose goal is to provide easy to deploy,
+      decentralized, and highly reliable synchronization. That means that a key
+      submitted to one SKS server will quickly be distributed to all key
+      servers, and even wildly out-of-date servers, or servers that experience
+      spotty connectivity, can fully synchronize with rest of the system.
+    '';
+    inherit (finalAttrs.src.meta) homepage;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/servers/sks/adapt-to-nixos.patch b/pkgs/servers/sks/adapt-to-nixos.patch
deleted file mode 100644
index b4403e8c7bc7..000000000000
--- a/pkgs/servers/sks/adapt-to-nixos.patch
+++ /dev/null
@@ -1,27 +0,0 @@
---- a/version.ml	2018-09-08 15:56:18.919154257 +0200
-+++ b/version.ml	2018-09-08 15:56:07.544028575 +0200
-@@ -24,16 +24,6 @@
- 
- let run () =
-   let bdb_version = Bdb.version () in
--  let dbstats_dir =
--    let split = Str.regexp_string "." in
--    let major_minor_string major minor =
--      sprintf "Further details about the BDB environment can be seen by \
--	  executing\ndb%s.%s_stat -x in the KDB and Ptree directories\n" major minor
--    in
--    match Str.split split bdb_version with
--    | major :: minor :: _ -> major_minor_string major minor
--    | [] | _ :: []        -> major_minor_string "X"   "Y"
--  in
-   printf "SKS version %s%s\n"
-     Common.version Common.version_suffix;
- 	
-@@ -44,5 +34,6 @@
-          requirement for recon of SKS %s\n"
-       Common.compatible_version_string;
- 	
--  printf "%s" dbstats_dir
-+  printf "Further details about the BDB environment can be seen by executing\n\
-+    db_stat -x in the KDB and PTree directories\n"
- 
diff --git a/pkgs/servers/sks/default.nix b/pkgs/servers/sks/default.nix
deleted file mode 100644
index 910e3b0fad39..000000000000
--- a/pkgs/servers/sks/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ocamlPackages,
-  perl,
-  zlib,
-  db,
-  nixosTests,
-}:
-
-let
-  inherit (ocamlPackages)
-    ocaml
-    findlib
-    cryptokit
-    num
-    ;
-in
-
-stdenv.mkDerivation rec {
-  pname = "sks";
-  version = "unstable-2021-02-04";
-
-  src = fetchFromGitHub {
-    owner = "SKS-Keyserver";
-    repo = "sks-keyserver";
-    rev = "c3ba6d5abb525dcb84745245631c410c11c07ec1";
-    sha256 = "0fql07sc69hv6jy7x5svb19977cdsz0p1j8wv53k045a6v7rw1jw";
-  };
-
-  # pkgs.db provides db_stat, not db$major.$minor_stat
-  patches = [
-    ./adapt-to-nixos.patch
-  ];
-
-  outputs = [
-    "out"
-    "webSamples"
-  ];
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-    perl
-  ];
-  buildInputs = [
-    zlib
-    db
-    cryptokit
-    num
-  ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "MANDIR=$(out)/share/man"
-  ];
-  preConfigure = ''
-    cp Makefile.local.unused Makefile.local
-    sed -i \
-      -e "s:^LIBDB=.*$:LIBDB=-ldb:g" \
-      Makefile.local
-  '';
-
-  preBuild = "make dep";
-
-  doCheck = true;
-  checkPhase = "./sks unit_test";
-
-  # Copy the web examples for the NixOS module
-  postInstall = "cp -R sampleWeb $webSamples";
-
-  passthru.tests.nixos = nixosTests.sks;
-
-  meta = {
-    description = "Easily deployable & decentralized OpenPGP keyserver";
-    longDescription = ''
-      SKS is an OpenPGP keyserver whose goal is to provide easy to deploy,
-      decentralized, and highly reliable synchronization. That means that a key
-      submitted to one SKS server will quickly be distributed to all key
-      servers, and even wildly out-of-date servers, or servers that experience
-      spotty connectivity, can fully synchronize with rest of the system.
-    '';
-    inherit (src.meta) homepage;
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3071fcbae403..ac5b20e38a95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3428,10 +3428,6 @@ with pkgs;
   # aka., pgp-tools
   simplescreenrecorder = libsForQt5.callPackage ../applications/video/simplescreenrecorder { };
 
-  sks = callPackage ../servers/sks {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_12;
-  };
-
   snapcast = callPackage ../applications/audio/snapcast {
     pulseaudioSupport = config.pulseaudio or stdenv.hostPlatform.isLinux;
   };
