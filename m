From: "randoneering" <justin@randoneering.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atuin-desktop: init at 0.1.3
Date: Sat, 04 Oct 2025 03:33:38 +0000
Message-ID: <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
In-Reply-To: <448422@nixpkgs.nixlore.dev>
References: <448422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448422/commits/d34bcc2b5891cae2dbb07416f1fa36c06efa4d60
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  11 +-
 pkgs/by-name/at/atuin-desktop/package.nix | 132 ++++++++++++++++++++++
 2 files changed, 137 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/at/atuin-desktop/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33beb9d78997..4cdc9f6b28fc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6485,7 +6485,6 @@
     github = "DimitarNestorov";
     githubId = 8790386;
   };
-
   diniamo = {
     name = "diniamo";
     email = "diniamo53@gmail.com";
@@ -21402,11 +21401,11 @@
     githubId = 210965013;
   };
   randoneering = {
-     name = "randoneering";
-     email = "justin@randoneering.tech";
-     github = "randoneering";
-     githubId = 127273550;
-   };
+    name = "randoneering";
+    email = "justin@randoneering.tech";
+    github = "randoneering";
+    githubId = 127273550;
+  };
   rane = {
     name = "Rane";
     email = "rane+git@junkyard.systems";
diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
new file mode 100644
index 000000000000..cd9f6b9eff38
--- /dev/null
+++ b/pkgs/by-name/at/atuin-desktop/package.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  wrapGAppsHook4,
+  dbus,
+  zlib,
+  fontconfig,
+  openssl,
+  libappindicator,
+  webkitgtk_4_1,
+  gtk3,
+  pango,
+  cairo,
+  gdk-pixbuf,
+  libsoup_3,
+  glib,
+  glib-networking,
+  gcc,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "atuin-desktop";
+  version = "0.1.3";
+
+  src = fetchurl {
+    url = "https://github.com/atuinsh/desktop/releases/download/v${finalAttrs.version}/Atuin_Desktop_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-bTDaXuIF0m66oGLl3RyPNXAsGU84ryG7Uf4HCGwDfg8=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    wrapGAppsHook4
+    pkg-config
+  ];
+
+  buildInputs = [
+    # System libraries
+    dbus
+    zlib
+    fontconfig
+
+    # GTK and related libraries
+    webkitgtk_4_1
+    libappindicator
+    gtk3
+    pango
+    cairo
+    gdk-pixbuf
+
+    # Network and utility libraries
+    libsoup_3
+
+    # GLib libraries
+    glib
+    glib-networking
+
+    # Runtime dependencies
+    gcc.cc.lib # For libgcc_s.so.1
+    openssl
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r usr/* $out/ || true
+
+    # Ensure desktop files exist and are properly configured
+    if [ -d $out/share/applications ]; then
+    for desktop in $out/share/applications/*.desktop; do
+        if [ -f "$desktop" ]; then
+        substituteInPlace "$desktop" \
+            --replace "Exec=/usr/bin/" "Exec=$out/bin/"
+        fi
+    done
+    fi
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # Ensure the binary can find all required libraries
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
+    )
+  '';
+
+  postFixup = ''
+    echo "=== Debugging binary ==="
+    if [ -f "$out/bin/atuin-desktop" ]; then
+      echo "Binary exists"
+      file "$out/bin/atuin-desktop"
+      ldd "$out/bin/atuin-desktop" || echo "ldd failed"
+      readelf -l "$out/bin/atuin-desktop" | grep interpreter || echo "No interpreter found"
+    else
+      echo "Binary not found, listing contents:"
+      find "$out" -name "*atuin*" -type f
+    fi
+    echo "=== End debugging ==="
+    find $out/bin -type f -executable | while read -r bin; do
+      echo "Patching binary: $bin"
+
+      # Check if it's an ELF binary
+      if file "$bin" | grep -q "ELF"; then
+        echo "  Setting interpreter..."
+        patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} "$bin" || echo "  Failed to set interpreter"
+
+        echo "  Setting rpath..."
+        patchelf --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} "$bin" || echo "  Failed to set rpath"
+
+        echo "  Shrinking rpath..."
+        patchelf --shrink-rpath "$bin" || echo "  Failed to shrink rpath"
+      fi
+    done
+  '';
+
+  meta = {
+    description = "Atuin Desktop";
+    homepage = "https://atuin.sh/#desktop-section";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      randoneering
+      dzervas
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
