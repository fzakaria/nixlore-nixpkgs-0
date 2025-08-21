From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] xsane: move to by-name
Date: Thu, 21 Aug 2025 08:34:06 +0000
Message-ID: <435514.patch.d64d3245d36e@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/d64d3245d36e4f3e8c956d2d30ade962cfa77b13
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sane/xsane.nix | 139 ----------------------
 pkgs/by-name/xs/xsane/package.nix         | 139 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 -
 3 files changed, 139 insertions(+), 141 deletions(-)
 delete mode 100644 pkgs/applications/graphics/sane/xsane.nix
 create mode 100644 pkgs/by-name/xs/xsane/package.nix

diff --git a/pkgs/applications/graphics/sane/xsane.nix b/pkgs/applications/graphics/sane/xsane.nix
deleted file mode 100644
index d575092d9bf3..000000000000
--- a/pkgs/applications/graphics/sane/xsane.nix
+++ /dev/null
@@ -1,139 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  sane-backends,
-  sane-frontends,
-  libX11,
-  gtk2,
-  pkg-config,
-  libpng,
-  libusb-compat-0_1,
-  gimpSupport ? false,
-  gimp,
-  nix-update-script,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xsane";
-  version = "0.999";
-
-  src = fetchFromGitLab {
-    owner = "frontend";
-    group = "sane-project";
-    repo = pname;
-    rev = version;
-    hash = "sha256-oOg94nUsT9LLKnHocY0S5g02Y9a1UazzZAjpEI/s+yM=";
-  };
-
-  # add all fedora patchs. fix gcc-14 build among other things
-  # https://src.fedoraproject.org/rpms/xsane/tree/main
-  patches =
-    let
-      fetchFedoraPatch =
-        { name, hash }:
-        fetchpatch {
-          inherit name hash;
-          url = "https://src.fedoraproject.org/rpms/xsane/raw/846ace0a29063335c708b01e9696eda062d7459c/f/${name}";
-        };
-    in
-    map fetchFedoraPatch [
-      {
-        name = "0001-Follow-new-convention-for-registering-gimp-plugin.patch";
-        hash = "sha256-yOY7URyc8HEHHynvdcZAV1Pri31N/rJ0ddPavOF5zLw=";
-      }
-      {
-        name = "xsane-0.995-close-fds.patch";
-        hash = "sha256-qE7larHpBEikz6OaOQmmi9jl6iQxy/QM7iDg9QrVV1o=";
-      }
-      {
-        name = "xsane-0.995-xdg-open.patch";
-        hash = "sha256-/kHwwuDC2naGEp4NALfaJ0pJe+9kYhV4TX1eGeARvq8=";
-      }
-      {
-        name = "xsane-0.996-no-eula.patch";
-        hash = "sha256-CYmp1zFg11PUPz9um2W7XF6pzCzafKSEn2nvPiUSxNo=";
-      }
-      {
-        name = "xsane-0.997-ipv6.patch";
-        hash = "sha256-D3xH++DHxyTKMxgatU+PNCVN1u5ajPc3gQxvzhMYIdM=";
-      }
-      {
-        name = "xsane-0.997-off-root-build.patch";
-        hash = "sha256-2LXQfMbvqP+TAhAmxRe6pBqNlSX4tVjhDkBHIfX9HcA=";
-      }
-      {
-        name = "xsane-0.998-desktop-file.patch";
-        hash = "sha256-3xEj6IaOk/FS8pv+/yaNjZpIoB+0Oei0QB9mD4/owkM=";
-      }
-      {
-        name = "xsane-0.998-libpng.patch";
-        hash = "sha256-0z292+Waa2g0PCQpUebdWprl9VDyBOY0XgqMJaIcRb8=";
-      }
-      {
-        name = "xsane-0.998-preview-selection.patch";
-        hash = "sha256-TZ8vRA+0qPY2Rqz0VNHjgkj3YPob/BW+zBoVqxnUhb8=";
-      }
-      {
-        name = "xsane-0.998-wmclass.patch";
-        hash = "sha256-RubFOs+hsZS+GdxF0yvLSy4v+Fi6vb9G6zfwWZcUlkY=";
-      }
-      {
-        name = "xsane-0.999-lcms2.patch";
-        hash = "sha256-eiAxa1lhFrinqBvlIhH+NP7WBKk0Plf2S+OVTcpxXac=";
-      }
-      {
-        name = "xsane-0.999-man-page.patch";
-        hash = "sha256-4g0w4x9boAIOA6s5eTzKMh2mkkRKtF1TZ9KgHNTDaAg=";
-      }
-      {
-        name = "xsane-0.999-no-file-selected.patch";
-        hash = "sha256-e/QKtvsIwU5yy0SJKAEAmhmCoxWqV6FHmAW41SbW/eI=";
-      }
-      {
-        name = "xsane-0.999-pdf-no-high-bpp.patch";
-        hash = "sha256-o3LmOvgERuB9CQ8RL2Nd40h1ePuuuGMSK1GN68QlJ6s=";
-      }
-      {
-        name = "xsane-0.999-signal-handling.patch";
-        hash = "sha256-JU9BJ6UIDa1FsuPaQKsxcjxvsJkwgmuopIqCVWY3LQ0=";
-      }
-      {
-        name = "xsane-0.999-snprintf-update.patch";
-        hash = "sha256-bSTeoIOLeJ4PEsBHR+ZUQLPmrc0D6aQzyJGlLVhXt8o=";
-      }
-      {
-        name = "xsane-configure-c99.patch";
-        hash = "sha256-ukaNGgzCGiQwbOzSguAqBIKOUzXofSC3lct812U/8gY=";
-      }
-    ];
-
-  preConfigure = ''
-    sed -e '/SANE_CAP_ALWAYS_SETTABLE/d' -i src/xsane-back-gtk.c
-    chmod a+rX -R .
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libpng
-    libusb-compat-0_1
-    sane-backends
-    sane-frontends
-    libX11
-    gtk2
-  ]
-  ++ lib.optional gimpSupport gimp;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    homepage = "http://www.sane-project.org/";
-    description = "Graphical scanning frontend for sane";
-    mainProgram = "xsane";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ melling ];
-  };
-}
diff --git a/pkgs/by-name/xs/xsane/package.nix b/pkgs/by-name/xs/xsane/package.nix
new file mode 100644
index 000000000000..d575092d9bf3
--- /dev/null
+++ b/pkgs/by-name/xs/xsane/package.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  sane-backends,
+  sane-frontends,
+  libX11,
+  gtk2,
+  pkg-config,
+  libpng,
+  libusb-compat-0_1,
+  gimpSupport ? false,
+  gimp,
+  nix-update-script,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xsane";
+  version = "0.999";
+
+  src = fetchFromGitLab {
+    owner = "frontend";
+    group = "sane-project";
+    repo = pname;
+    rev = version;
+    hash = "sha256-oOg94nUsT9LLKnHocY0S5g02Y9a1UazzZAjpEI/s+yM=";
+  };
+
+  # add all fedora patchs. fix gcc-14 build among other things
+  # https://src.fedoraproject.org/rpms/xsane/tree/main
+  patches =
+    let
+      fetchFedoraPatch =
+        { name, hash }:
+        fetchpatch {
+          inherit name hash;
+          url = "https://src.fedoraproject.org/rpms/xsane/raw/846ace0a29063335c708b01e9696eda062d7459c/f/${name}";
+        };
+    in
+    map fetchFedoraPatch [
+      {
+        name = "0001-Follow-new-convention-for-registering-gimp-plugin.patch";
+        hash = "sha256-yOY7URyc8HEHHynvdcZAV1Pri31N/rJ0ddPavOF5zLw=";
+      }
+      {
+        name = "xsane-0.995-close-fds.patch";
+        hash = "sha256-qE7larHpBEikz6OaOQmmi9jl6iQxy/QM7iDg9QrVV1o=";
+      }
+      {
+        name = "xsane-0.995-xdg-open.patch";
+        hash = "sha256-/kHwwuDC2naGEp4NALfaJ0pJe+9kYhV4TX1eGeARvq8=";
+      }
+      {
+        name = "xsane-0.996-no-eula.patch";
+        hash = "sha256-CYmp1zFg11PUPz9um2W7XF6pzCzafKSEn2nvPiUSxNo=";
+      }
+      {
+        name = "xsane-0.997-ipv6.patch";
+        hash = "sha256-D3xH++DHxyTKMxgatU+PNCVN1u5ajPc3gQxvzhMYIdM=";
+      }
+      {
+        name = "xsane-0.997-off-root-build.patch";
+        hash = "sha256-2LXQfMbvqP+TAhAmxRe6pBqNlSX4tVjhDkBHIfX9HcA=";
+      }
+      {
+        name = "xsane-0.998-desktop-file.patch";
+        hash = "sha256-3xEj6IaOk/FS8pv+/yaNjZpIoB+0Oei0QB9mD4/owkM=";
+      }
+      {
+        name = "xsane-0.998-libpng.patch";
+        hash = "sha256-0z292+Waa2g0PCQpUebdWprl9VDyBOY0XgqMJaIcRb8=";
+      }
+      {
+        name = "xsane-0.998-preview-selection.patch";
+        hash = "sha256-TZ8vRA+0qPY2Rqz0VNHjgkj3YPob/BW+zBoVqxnUhb8=";
+      }
+      {
+        name = "xsane-0.998-wmclass.patch";
+        hash = "sha256-RubFOs+hsZS+GdxF0yvLSy4v+Fi6vb9G6zfwWZcUlkY=";
+      }
+      {
+        name = "xsane-0.999-lcms2.patch";
+        hash = "sha256-eiAxa1lhFrinqBvlIhH+NP7WBKk0Plf2S+OVTcpxXac=";
+      }
+      {
+        name = "xsane-0.999-man-page.patch";
+        hash = "sha256-4g0w4x9boAIOA6s5eTzKMh2mkkRKtF1TZ9KgHNTDaAg=";
+      }
+      {
+        name = "xsane-0.999-no-file-selected.patch";
+        hash = "sha256-e/QKtvsIwU5yy0SJKAEAmhmCoxWqV6FHmAW41SbW/eI=";
+      }
+      {
+        name = "xsane-0.999-pdf-no-high-bpp.patch";
+        hash = "sha256-o3LmOvgERuB9CQ8RL2Nd40h1ePuuuGMSK1GN68QlJ6s=";
+      }
+      {
+        name = "xsane-0.999-signal-handling.patch";
+        hash = "sha256-JU9BJ6UIDa1FsuPaQKsxcjxvsJkwgmuopIqCVWY3LQ0=";
+      }
+      {
+        name = "xsane-0.999-snprintf-update.patch";
+        hash = "sha256-bSTeoIOLeJ4PEsBHR+ZUQLPmrc0D6aQzyJGlLVhXt8o=";
+      }
+      {
+        name = "xsane-configure-c99.patch";
+        hash = "sha256-ukaNGgzCGiQwbOzSguAqBIKOUzXofSC3lct812U/8gY=";
+      }
+    ];
+
+  preConfigure = ''
+    sed -e '/SANE_CAP_ALWAYS_SETTABLE/d' -i src/xsane-back-gtk.c
+    chmod a+rX -R .
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libpng
+    libusb-compat-0_1
+    sane-backends
+    sane-frontends
+    libX11
+    gtk2
+  ]
+  ++ lib.optional gimpSupport gimp;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "http://www.sane-project.org/";
+    description = "Graphical scanning frontend for sane";
+    mainProgram = "xsane";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ melling ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 423934a08c33..7a1b578e9317 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15851,8 +15851,6 @@ with pkgs;
     openssl = openssl_1_1;
   };
 
-  xsane = callPackage ../applications/graphics/sane/xsane.nix { };
-
   xsw = callPackage ../applications/misc/xsw {
     # Enable the next line to use this in terminal.
     # Note that it requires sixel capable terminals such as mlterm
