From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] publii: init at 0.48.1
Date: Tue, 20 Oct 2026 04:34:17 +0000
Message-ID: <576230.patch.874a0863e71c@nixpkgs.nixlore.dev>
In-Reply-To: <576230@nixpkgs.nixlore.dev>
References: <576230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576230/commits/874a0863e71c50e0fa1095d79d31cac1ddf7ee60
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/publii/package.nix | 138 +++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix         |   1 -
 2 files changed, 138 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pu/publii/package.nix

diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
new file mode 100644
index 000000000000..c3dee3541837
--- /dev/null
+++ b/pkgs/by-name/pu/publii/package.nix
@@ -0,0 +1,138 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  nix-update-script,
+  asar,
+  autoPatchelfHook,
+  makeShellWrapper,
+  wrapGAppsHook3,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  glib,
+  glibc,
+  gtk3,
+  libsecret,
+  libgbm,
+  libGL,
+  musl,
+  nss,
+  pango,
+  udev,
+  xdg-utils,
+  libx11,
+  libxcb,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "publii";
+  version = "0.48.1";
+
+  src = fetchurl {
+    url = "https://getpublii.com/download/Publii-${finalAttrs.version}.deb";
+    hash = "sha256-PUE0ZgazNwanmLmr3qd6t2eRJFQF9SwSMGQbuahu6oI=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontWrapGApps = true;
+
+  nativeBuildInputs = [
+    asar
+    autoPatchelfHook
+    makeShellWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    glib
+    glibc
+    gtk3
+    libsecret
+    libgbm
+    musl
+    nss
+    pango
+    libx11
+    libxcb
+  ];
+
+  unpackPhase = ''
+    # A .deb is an ar archive. Only its data.tar.xz payload
+    # (the files to install) is needed, not the control metadata.
+    ar p $src data.tar.xz | tar xJ
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # Holds the Publii wrapper created by makeWrapper in preFixup.
+    mkdir -p $out/bin
+
+    # Desktop entry and icons.
+    mv usr/share $out
+
+    # Launch through the wrapper on PATH instead of the original /opt path.
+    substituteInPlace $out/share/applications/Publii.desktop \
+      --replace-fail 'Exec=/opt/Publii/Publii' 'Exec=Publii'
+
+    # The prebuilt Electron app lives in /opt/Publii in the .deb; keep that
+    # layout under $out so the wrapper in preFixup can point at it.
+    mv opt $out
+
+    # Publii copies bundled files (default theme, site templates, vendor
+    # assets) into ~/Documents/Publii with fs-extra, which preserves the
+    # read-only modes of the Nix store and leaves the copies unmodifiable.
+    # Unpack the asar so fs-extra can be patched to always add u+w; Electron
+    # loads resources/app when app.asar is absent.
+    pushd $out/opt/Publii/resources
+    asar extract app.asar app
+    rm -r app.asar app.asar.unpacked
+    substituteInPlace app/node_modules/fs-extra/lib/copy/copy-sync.js \
+      --replace-fail 'return fs.chmodSync(dest, srcMode)' 'return fs.chmodSync(dest, srcMode | 0o200)'
+    popd
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    makeWrapper $out/opt/Publii/Publii $out/bin/Publii \
+      "''${gappsWrapperArgs[@]}" \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libGL
+          udev
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Static Site CMS with GUI to build privacy-focused SEO-friendly website";
+    mainProgram = "Publii";
+    longDescription = ''
+      Creating a website doesn't have to be complicated or expensive. With Publii, the most
+      intuitive static site CMS, you can create a beautiful, safe, and privacy-friendly website
+      quickly and easily; perfect for anyone who wants a fast, secure website in a flash.
+    '';
+    homepage = "https://getpublii.com";
+    changelog = "https://github.com/getpublii/publii/releases";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ amz-x ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09b0d7faf637..7ef789c48649 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2209,7 +2209,6 @@ mapAliases {
   proxysql = throw "'proxysql' has been removed because it was unmaintained within nixpkgs"; # Added 2026-09-08
   pscid = throw "'pscid' has been removed because it was unmaintained upstream"; # Added 2025-12-12
   psi = throw "'psi' has been removed as it depended on EOL qt5 webengine. Consider moving to psi-plus, a somewhat more maintained fork."; # Added 2026-04-15
-  publii = throw "'publii' has been removed due to lack of maintence in nixpkgs and using an EOL Electron"; # Added 2026-09-17
   pulp = throw "'pulp' has been removed because it was unmaintained upstream"; # Added 2025-12-12
   pulseaudio-dlna = throw "'pulseaudio-dlna' has been removed because its upstream fork is inactive and Debian removed it as RC-buggy; use 'pa-dlna' instead."; # Added 2026-09-02
   puppet = warnAlias "'puppet' has been replaced by 'openvox'" openvox; # Added 2026-07-07
