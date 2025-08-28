From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feh: move to pkgs/by-name
Date: Thu, 28 Aug 2025 07:40:47 +0000
Message-ID: <437823.patch.63aa3b433f2e@nixpkgs.nixlore.dev>
In-Reply-To: <437823@nixpkgs.nixlore.dev>
References: <437823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437823/commits/63aa3b433f2ea5b3735549ab8045e063c705f299
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/feh/default.nix | 81 ----------------------
 pkgs/by-name/fe/feh/package.nix            | 81 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 81 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/graphics/feh/default.nix
 create mode 100644 pkgs/by-name/fe/feh/package.nix

diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
deleted file mode 100644
index 09c9d15efb99..000000000000
--- a/pkgs/applications/graphics/feh/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  xorg,
-  imlib2Full,
-  libjpeg,
-  libpng,
-  curl,
-  libexif,
-  jpegexiforient,
-  perl,
-  enableAutoreload ? !stdenv.hostPlatform.isDarwin,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "feh";
-  version = "3.10.3";
-
-  src = fetchFromGitHub {
-    owner = "derf";
-    repo = "feh";
-    rev = finalAttrs.version;
-    hash = "sha256-FtaFoLjI3HTLAxRTucp5VDYS73UuWqw9r9UWKK6T+og=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-    "doc"
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [
-    xorg.libXt
-    xorg.libX11
-    xorg.libXinerama
-    imlib2Full
-    libjpeg
-    libpng
-    curl
-    libexif
-  ];
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "exif=1"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin "verscmp=0"
-  ++ lib.optional enableAutoreload "inotify=1";
-
-  installTargets = [ "install" ];
-  postInstall = ''
-    wrapProgram "$out/bin/feh" --prefix PATH : "${
-      lib.makeBinPath [
-        libjpeg
-        jpegexiforient
-      ]
-    }" \
-                               --add-flags '--theme=feh'
-  '';
-
-  nativeCheckInputs = lib.singleton (perl.withPackages (p: [ p.TestCommand ]));
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Light-weight image viewer";
-    homepage = "https://feh.finalrewind.org/";
-    # released under a variant of the MIT license
-    # https://spdx.org/licenses/MIT-feh.html
-    license = licenses.mit-feh;
-    maintainers = with maintainers; [
-      gepbird
-      globin
-    ];
-    platforms = platforms.unix;
-    mainProgram = "feh";
-  };
-})
diff --git a/pkgs/by-name/fe/feh/package.nix b/pkgs/by-name/fe/feh/package.nix
new file mode 100644
index 000000000000..09c9d15efb99
--- /dev/null
+++ b/pkgs/by-name/fe/feh/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  xorg,
+  imlib2Full,
+  libjpeg,
+  libpng,
+  curl,
+  libexif,
+  jpegexiforient,
+  perl,
+  enableAutoreload ? !stdenv.hostPlatform.isDarwin,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "feh";
+  version = "3.10.3";
+
+  src = fetchFromGitHub {
+    owner = "derf";
+    repo = "feh";
+    rev = finalAttrs.version;
+    hash = "sha256-FtaFoLjI3HTLAxRTucp5VDYS73UuWqw9r9UWKK6T+og=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    xorg.libXt
+    xorg.libX11
+    xorg.libXinerama
+    imlib2Full
+    libjpeg
+    libpng
+    curl
+    libexif
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "exif=1"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "verscmp=0"
+  ++ lib.optional enableAutoreload "inotify=1";
+
+  installTargets = [ "install" ];
+  postInstall = ''
+    wrapProgram "$out/bin/feh" --prefix PATH : "${
+      lib.makeBinPath [
+        libjpeg
+        jpegexiforient
+      ]
+    }" \
+                               --add-flags '--theme=feh'
+  '';
+
+  nativeCheckInputs = lib.singleton (perl.withPackages (p: [ p.TestCommand ]));
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Light-weight image viewer";
+    homepage = "https://feh.finalrewind.org/";
+    # released under a variant of the MIT license
+    # https://spdx.org/licenses/MIT-feh.html
+    license = licenses.mit-feh;
+    maintainers = with maintainers; [
+      gepbird
+      globin
+    ];
+    platforms = platforms.unix;
+    mainProgram = "feh";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c0a9779f47f..66ee99867806 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11620,8 +11620,6 @@ with pkgs;
 
   fclones = callPackage ../tools/misc/fclones { };
 
-  feh = callPackage ../applications/graphics/feh { };
-
   buildMozillaMach =
     opts: callPackage (import ../build-support/build-mozilla-mach/default.nix opts) { };
 
