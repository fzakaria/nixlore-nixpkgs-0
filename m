From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] petrifoo: drop
Date: Tue, 02 Dec 2025 23:37:26 +0000
Message-ID: <467307.patch.032743d47bf6@nixpkgs.nixlore.dev>
In-Reply-To: <467307@nixpkgs.nixlore.dev>
References: <467307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467307/commits/032743d47bf6688bc43d16c046ee4362e0bea086
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petrifoo/package.nix | 73 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/pe/petrifoo/package.nix

diff --git a/pkgs/by-name/pe/petrifoo/package.nix b/pkgs/by-name/pe/petrifoo/package.nix
deleted file mode 100644
index 864c1668c47a..000000000000
--- a/pkgs/by-name/pe/petrifoo/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  alsa-lib,
-  cmake,
-  gtk2,
-  libjack2,
-  gnome2,
-  libpthreadstubs,
-  libsamplerate,
-  libsndfile,
-  libtool,
-  libxml2,
-  pkg-config,
-  openssl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "petri-foo";
-  version = "0.1.87";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/petri-foo/petri-foo-${finalAttrs.version}.tar.bz2";
-    sha256 = "0b25iicgn8c42487fdw32ycfrll1pm2zjgy5djvgw6mfcaa4gizh";
-  };
-
-  patches = [
-    # Pull patch pending upstream inclusion for -fno-common toollchain support:
-    #  https://github.com/petri-foo/Petri-Foo/pull/43
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/petri-foo/Petri-Foo/commit/6a3256c9b619b1fed18ad15063f110e8d91aa6fe.patch";
-      sha256 = "05yc4g22iwnd054jmvihrl461yr0cxnghslfrbhan6bac6fcvlal";
-    })
-  ];
-
-  # See https://github.com/NixOS/nixpkgs/issues/445447
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 2.6)" \
-      "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    alsa-lib
-    gtk2
-    libjack2
-    gnome2.libgnomecanvas
-    libpthreadstubs
-    libsamplerate
-    libsndfile
-    libtool
-    libxml2
-    openssl
-  ];
-
-  meta = {
-    description = "MIDI controllable audio sampler";
-    longDescription = "a fork of Specimen";
-    homepage = "https://petri-foo.sourceforge.net";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-    mainProgram = "petri-foo";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c296683900cf..13bb1ef0156f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1396,6 +1396,7 @@ mapAliases {
   percona-xtrabackup_innovation = throw "'percona-xtrabackup_innovation' has been renamed to/replaced by 'percona-xtrabackup'"; # Converted to throw 2025-10-27
   percona-xtrabackup_lts = throw "'percona-xtrabackup_lts' has been renamed to/replaced by 'percona-xtrabackup'"; # Converted to throw 2025-10-27
   peruse = throw "'peruse' has been removed as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
+  petrifoo = throw "'petrifoo' was remove due to lack of maintenance and relying on gtk2"; # Added 2025-12-02
   pg_cron = throw "'pg_cron' has been removed. Use 'postgresqlPackages.pg_cron' instead."; # Added 2025-07-19
   pg_hll = throw "'pg_hll' has been removed. Use 'postgresqlPackages.pg_hll' instead."; # Added 2025-07-19
   pg_repack = throw "'pg_repack' has been removed. Use 'postgresqlPackages.pg_repack' instead."; # Added 2025-07-19
