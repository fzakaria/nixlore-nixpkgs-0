From: "Confused-Engineer" <dpierce33100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jellyfin2samsung: init at 2.2.1.0
Date: Thu, 14 May 2026 18:23:05 +0000
Message-ID: <520165.patch.2ddbb6cbc763@nixpkgs.nixlore.dev>
In-Reply-To: <520165@nixpkgs.nixlore.dev>
References: <520165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520165/commits/2ddbb6cbc7633751bdcfdbc9a7609952e3d92df9
X-GitHub-Login: Confused-Engineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |   6 +
 pkgs/by-name/je/jellyfin2samsung/package.nix | 206 +++++++++++++++++++
 2 files changed, 212 insertions(+)
 create mode 100644 pkgs/by-name/je/jellyfin2samsung/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a8d6c65ff966..758ca0983d81 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5490,6 +5490,12 @@
     githubId = 29258035;
     name = "Alexander Loll";
   };
+  confused-engineer = {
+    email = "dpierce33100@gmail.com";
+    github = "Confused-Engineer";
+    githubId = 101591048;
+    name = "Confused-Engineer";
+  };
   congee = {
     email = "changshengwu@pm.me";
     matrix = "@congeec:matrix.org";
diff --git a/pkgs/by-name/je/jellyfin2samsung/package.nix b/pkgs/by-name/je/jellyfin2samsung/package.nix
new file mode 100644
index 000000000000..04d20b0b965d
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin2samsung/package.nix
@@ -0,0 +1,206 @@
+{
+  lib,
+  pkgs,
+}:
+
+let
+  # https://github.com/Jellyfin2Samsung/Samsung-Jellyfin-Installer/releases/
+  version = "2.2.1.0";
+
+  src = pkgs.fetchurl {
+    url = "https://github.com/Jellyfin2Samsung/Samsung-Jellyfin-Installer/releases/download/v${version}/Jellyfin2Samsung-v${version}-linux-x64.tar.gz";
+    #  sha256 is taken from the repo's release page, which github generates
+    sha256 = "b8232903ee3c402c00f68bc90bacff4b87287004c1b92a068863a5f1f66b01cb";
+  };
+
+  krb5WithUnversionedLib = pkgs.runCommand "krb5-unversioned-so" { } ''
+    mkdir -p $out/lib
+    ln -s ${pkgs.krb5}/lib/libgssapi_krb5.so.2 $out/lib/libgssapi_krb5.so
+  '';
+
+  # Unwrap the tarball into a derivation
+  jellyfin2samsung-unwrapped = pkgs.stdenv.mkDerivation {
+    pname = "jellyfin2samsung-unwrapped";
+    inherit version src;
+
+    # The tarball might not have a top-level directory
+    sourceRoot = ".";
+
+    # FHS env provides all libraries at runtime
+    dontBuild = true;
+    dontConfigure = true;
+    dontPatchELF = true;
+    dontStrip = true;
+    dontFixup = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/lib/jellyfin2samsung
+
+      # Handle both cases: tarball with top-level dir or flat files
+      if [ -f Jellyfin2Samsung ]; then
+        cp -r . $out/lib/jellyfin2samsung/
+      elif [ -d Jellyfin2Samsung-linux-x64 ]; then
+        cp -r Jellyfin2Samsung-linux-x64/* $out/lib/jellyfin2samsung/
+      else
+        # Find wherever the main binary ended up
+        find . -name 'Jellyfin2Samsung' -type f | head -1 | xargs -I{} dirname {} | xargs -I{} cp -r {}/* $out/lib/jellyfin2samsung/
+      fi
+
+      chmod +x $out/lib/jellyfin2samsung/Jellyfin2Samsung || true
+
+      runHook postInstall
+    '';
+  };
+
+  # FHS environment so all dynamically linked binaries (TizenSdb, .NET native
+  # libs, etc.) work without patching
+  fhs = pkgs.buildFHSEnv {
+    name = "Jellyfin2Samsung";
+
+    targetPkgs =
+      p: with p; [
+        # ── core .NET runtime ──────────────────────────────────────────────────
+        stdenv.cc.cc.lib
+        openssl
+        icu
+        zlib
+        libgcc.lib
+        krb5
+        krb5WithUnversionedLib
+
+        # ── Skia / font rendering ─────────────────────────────────────────────
+        fontconfig
+        freetype
+        libGL
+
+        # ── X11 / Avalonia backend ─────────────────────────────────────────────
+        p.xorg.libX11
+        p.xorg.libICE
+        p.xorg.libSM
+        p.xorg.libXext
+        p.xorg.libXcursor
+        p.xorg.libXi
+        p.xorg.libXrandr
+        p.xorg.libXrender
+        p.xorg.libXinerama
+        p.xorg.libXcomposite
+        p.xorg.libXdamage
+        p.xorg.libXfixes
+        p.xorg.libXtst
+
+        # ── networking / utilities used by the app ─────────────────────────────
+        nmap
+        iproute2
+        curl
+        wget
+      ];
+
+    runScript = pkgs.writeShellScript "jellyfin2samsung-run" ''
+      # The app writes Logs/, Assets/, certs, etc. next to its own binary.
+      # The Nix store is read-only, so we maintain a writable copy in the
+      # user's home directory and sync new versions automatically.
+      APP_DIR="$HOME/.local/share/jellyfin2samsung"
+      STAMP="$APP_DIR/.nix-version"
+      CURRENT="${jellyfin2samsung-unwrapped}"
+
+      # (Re)create the writable copy when the Nix store path changes (i.e. upgrade)
+      if [ ! -f "$STAMP" ] || [ "$(cat "$STAMP")" != "$CURRENT" ]; then
+        echo "Setting up Jellyfin2Samsung in $APP_DIR ..."
+
+        # Back up user data dirs if they exist
+        TMPBACK="$(mktemp -d)"
+        for d in Logs Certs Settings; do
+          if [ -d "$APP_DIR/$d" ]; then
+            mv "$APP_DIR/$d" "$TMPBACK/$d"
+          fi
+        done
+
+        # Clean and recreate
+        rm -rf "$APP_DIR"
+        mkdir -p "$APP_DIR"
+
+        # Copy fresh app files
+        cp -r ${jellyfin2samsung-unwrapped}/lib/jellyfin2samsung/* "$APP_DIR/"
+        chmod -R u+w "$APP_DIR"
+
+        # Restore user data
+        for d in Logs Certs Settings; do
+          if [ -d "$TMPBACK/$d" ]; then
+            rm -rf "$APP_DIR/$d"
+            mv "$TMPBACK/$d" "$APP_DIR/$d"
+          fi
+        done
+        rm -rf "$TMPBACK"
+
+        echo "$CURRENT" > "$STAMP"
+      fi
+
+      cd "$APP_DIR"
+      exec ./Jellyfin2Samsung "$@"
+    '';
+
+    meta = with pkgs.lib; {
+      description = "One-click Jellyfin installer for Samsung Tizen Smart TVs";
+      homepage = "https://github.com/Jellyfin2Samsung/Samsung-Jellyfin-Installer";
+      license = licenses.mit;
+      platforms = [ "x86_64-linux" ];
+      mainProgram = "Jellyfin2Samsung";
+    };
+  };
+
+in
+pkgs.stdenv.mkDerivation {
+  pname = "jellyfin2samsung";
+  inherit version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ pkgs.copyDesktopItems ];
+
+  installPhase = ''
+        runHook preInstall
+
+        # Symlink the FHS-wrapped binary
+        mkdir -p $out/bin
+        ln -s ${fhs}/bin/Jellyfin2Samsung $out/bin/Jellyfin2Samsung
+
+        # Desktop Icon
+        mkdir -p $out/share/icons/hicolor/256x256/apps
+        cp ${jellyfin2samsung-unwrapped}/lib/jellyfin2samsung/Assets/jelly2sams.png \
+            $out/share/icons/hicolor/256x256/apps/jellyfin2samsung.png
+
+        # Desktop entry for app launchers
+        mkdir -p $out/share/applications
+        cat > $out/share/applications/jellyfin2samsung.desktop <<EOF
+    [Desktop Entry]
+    Name=Jellyfin2Samsung
+    Comment=Install Jellyfin on your Samsung Smart TV
+    Exec=$out/bin/Jellyfin2Samsung
+    Icon=$out/share/icons/hicolor/256x256/apps/jellyfin2samsung.png
+    Terminal=false
+    Type=Application
+    Categories=Utility;Network;
+    Keywords=jellyfin;samsung;tizen;tv;
+    StartupWMClass=Jellyfin2Samsung
+    EOF
+
+        runHook postInstall
+  '';
+
+  meta = with pkgs.lib; {
+    description = "One-click Jellyfin installer for Samsung Tizen Smart TVs";
+    homepage = "https://github.com/Jellyfin2Samsung/Samsung-Jellyfin-Installer";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "Jellyfin2Samsung";
+    maintainers = with lib.maintainers; [
+      confused-engineer
+    ];
+  };
+}
