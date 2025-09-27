From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ir-lv2: move to by-name
Date: Sat, 27 Sep 2025 08:59:10 +0000
Message-ID: <446584.patch.b6b1c049efdd@nixpkgs.nixlore.dev>
In-Reply-To: <446584@nixpkgs.nixlore.dev>
References: <446584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446584/commits/b6b1c049efdd2276ba3be4d66cb0ad0890712f5b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ir.lv2/default.nix | 56 ----------------------
 pkgs/by-name/ir/ir-lv2/package.nix         | 56 ++++++++++++++++++++++
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            |  2 -
 4 files changed, 57 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/audio/ir.lv2/default.nix
 create mode 100644 pkgs/by-name/ir/ir-lv2/package.nix

diff --git a/pkgs/applications/audio/ir.lv2/default.nix b/pkgs/applications/audio/ir.lv2/default.nix
deleted file mode 100644
index 797c452c861f..000000000000
--- a/pkgs/applications/audio/ir.lv2/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  fftw,
-  gtk2,
-  lv2,
-  libsamplerate,
-  libsndfile,
-  pkg-config,
-  zita-convolver,
-}:
-
-stdenv.mkDerivation {
-  pname = "ir.lv2";
-  version = "0-unstable-2018-06-21";
-
-  src = fetchgit {
-    url = "https://git.hq.sig7.se/ir.lv2.git";
-    rev = "38bf3ec7d370d8234dd55be99c14cf9533b43c60";
-    sha256 = "sha256-5toZYQX2oIAfQ5XPMMN+HGNE4FOE/t6mciih/OpU1dw=";
-  };
-
-  buildInputs = [
-    fftw
-    gtk2
-    lv2
-    libsamplerate
-    libsndfile
-    zita-convolver
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  env.NIX_CFLAGS_COMPILE = "-fpermissive";
-
-  postBuild = "make convert4chan";
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    mkdir "$out/include"
-    mkdir -p "$out/share/doc"
-
-    make PREFIX="$out" INSTDIR="$out/lib/lv2" install
-    install -Dm755 convert4chan "$out/bin/convert4chan"
-  '';
-
-  meta = with lib; {
-    homepage = "http://factorial.hu/plugins/lv2/ir";
-    description = "Zero-latency, realtime, high performance signal convolver especially for creating reverb effects";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.magnetophon ];
-    platforms = platforms.linux;
-    mainProgram = "convert4chan";
-  };
-}
diff --git a/pkgs/by-name/ir/ir-lv2/package.nix b/pkgs/by-name/ir/ir-lv2/package.nix
new file mode 100644
index 000000000000..797c452c861f
--- /dev/null
+++ b/pkgs/by-name/ir/ir-lv2/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  fftw,
+  gtk2,
+  lv2,
+  libsamplerate,
+  libsndfile,
+  pkg-config,
+  zita-convolver,
+}:
+
+stdenv.mkDerivation {
+  pname = "ir.lv2";
+  version = "0-unstable-2018-06-21";
+
+  src = fetchgit {
+    url = "https://git.hq.sig7.se/ir.lv2.git";
+    rev = "38bf3ec7d370d8234dd55be99c14cf9533b43c60";
+    sha256 = "sha256-5toZYQX2oIAfQ5XPMMN+HGNE4FOE/t6mciih/OpU1dw=";
+  };
+
+  buildInputs = [
+    fftw
+    gtk2
+    lv2
+    libsamplerate
+    libsndfile
+    zita-convolver
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  env.NIX_CFLAGS_COMPILE = "-fpermissive";
+
+  postBuild = "make convert4chan";
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    mkdir "$out/include"
+    mkdir -p "$out/share/doc"
+
+    make PREFIX="$out" INSTDIR="$out/lib/lv2" install
+    install -Dm755 convert4chan "$out/bin/convert4chan"
+  '';
+
+  meta = with lib; {
+    homepage = "http://factorial.hu/plugins/lv2/ir";
+    description = "Zero-latency, realtime, high performance signal convolver especially for creating reverb effects";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.magnetophon ];
+    platforms = platforms.linux;
+    mainProgram = "convert4chan";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bbbed1b95cf3..cc07973a4efa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1195,6 +1195,7 @@ mapAliases {
   ipfs-migrator-unwrapped = kubo-migrator-unwrapped; # Added 2022-09-27
   ipfs-migrator = kubo-migrator; # Added 2022-09-27
   iproute = throw "'iproute' has been renamed to/replaced by 'iproute2'"; # Converted to throw 2024-10-17
+  ir.lv2 = ir-lv2; # Added 2025-09-37
   irrlichtmt = throw "irrlichtmt has been removed because it was moved into the Minetest repo"; # Added 2024-08-12
   isl_0_11 = throw "isl_0_11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
   isl_0_14 = throw "isl_0_14 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d92634cb035..f06aa63af472 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11931,8 +11931,6 @@ with pkgs;
     lua = lua5_1;
   };
 
-  ir.lv2 = callPackage ../applications/audio/ir.lv2 { };
-
   jabcode = callPackage ../development/libraries/jabcode { };
 
   jabcode-writer = callPackage ../development/libraries/jabcode {
