From: "snapetech" <keith@snape.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pleazyng-bin: init at 3.0.7
Date: Mon, 09 Nov 2026 22:56:04 +0000
Message-ID: <585758.patch.16d49b98205b@nixpkgs.nixlore.dev>
In-Reply-To: <585758@nixpkgs.nixlore.dev>
References: <585758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585758/commits/16d49b98205b649dc8a698a5d24403d32be78034
X-GitHub-Login: snapetech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the immutable Pleazyng binary bundles with byte-matched WebKit helpers and native loader-cache generation. Fetch GPL packaging scripts from a pinned upstream commit without relicensing them.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../org.snapetech.pleazyng.desktop            |  11 ++
 pkgs/by-name/pl/pleazyng-bin/package.nix      | 178 ++++++++++++++++++
 .../pl/pleazyng-bin/webkit-runtime.json       |  16 ++
 3 files changed, 205 insertions(+)
 create mode 100644 pkgs/by-name/pl/pleazyng-bin/org.snapetech.pleazyng.desktop
 create mode 100644 pkgs/by-name/pl/pleazyng-bin/package.nix
 create mode 100644 pkgs/by-name/pl/pleazyng-bin/webkit-runtime.json

diff --git a/pkgs/by-name/pl/pleazyng-bin/org.snapetech.pleazyng.desktop b/pkgs/by-name/pl/pleazyng-bin/org.snapetech.pleazyng.desktop
new file mode 100644
index 000000000000..cab17ff08793
--- /dev/null
+++ b/pkgs/by-name/pl/pleazyng-bin/org.snapetech.pleazyng.desktop
@@ -0,0 +1,11 @@
+[Desktop Entry]
+Type=Application
+Name=Pleazyng
+Comment=Plex client with Jellyfin and Emby support, offline downloads, and HDR
+Exec=pleazyng %u
+MimeType=x-scheme-handler/pleazyng;x-scheme-handler/plezyng;x-scheme-handler/plezxyng;
+Icon=pleazyng
+Terminal=false
+Categories=AudioVideo;Video;Player;
+Keywords=plex;jellyfin;media;streaming;video;
+StartupWMClass=pleazyng
diff --git a/pkgs/by-name/pl/pleazyng-bin/package.nix b/pkgs/by-name/pl/pleazyng-bin/package.nix
new file mode 100644
index 000000000000..708b8f65bb06
--- /dev/null
+++ b/pkgs/by-name/pl/pleazyng-bin/package.nix
@@ -0,0 +1,178 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  buildFHSEnv,
+  python3,
+  gdk-pixbuf,
+  libx11,
+  libxext,
+  libxrender,
+  libxcb,
+  fontconfig,
+  binutils,
+  gnutar,
+  zstd,
+}:
+let
+  version = "3.0.7";
+  # Fetch GPL packaging helpers with their original license rather than vendoring
+  # them as Nixpkgs contributions under COPYING.
+  relocateCaches = fetchurl {
+    url = "https://raw.githubusercontent.com/snapetech-org/pleazyng/a8b0105b74659166ad85605cf754851c09fbfb9f/linux/packaging/flatpak/relocate-caches.py";
+    sha256 = "39afab559ba590a1eea0ad59a687234483d3377fd77ecda9f007da9823179921";
+  };
+  rebuildPixbuf = fetchurl {
+    url = "https://raw.githubusercontent.com/snapetech-org/pleazyng/a8b0105b74659166ad85605cf754851c09fbfb9f/linux/packaging/rebuild-pixbuf-cache.py";
+    sha256 = "ab9ae42d2061af4f6b1dfd9aab2abd88416cefd0082a31217d0ea7e9b3251325";
+  };
+  webkitInstaller = fetchurl {
+    url = "https://raw.githubusercontent.com/snapetech-org/pleazyng/a8b0105b74659166ad85605cf754851c09fbfb9f/linux/packaging/install-webkit-helpers.py";
+    sha256 = "fc28ccb4ff06df8fd5ff4212f84d221143560b9309ad497cf47b72c366ed71ba";
+  };
+
+  sources = {
+    x86_64-linux = {
+      arch = "x64";
+      sha256 = "fbe98082916f0131981d71e4fee4dba900a2da1b62d9f82b9a3555e1da09fde9";
+    };
+    aarch64-linux = {
+      arch = "arm64";
+      sha256 = "6d02b9fc2d7fb142093e9b5b34846674339ae068c722e51db80f65413a31643d";
+    };
+  };
+  source =
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Pleazyng release bundles support x86_64-linux and aarch64-linux");
+  bundle = stdenvNoCC.mkDerivation {
+    pname = "pleazyng-bundle";
+    inherit version;
+    src = fetchurl {
+      url = "https://github.com/snapetech-org/pleazyng/releases/download/v3.0.7/pleazyng-linux-${source.arch}.tar.gz";
+      inherit (source) sha256;
+    };
+    # Preserve native engines, models and providers exactly as released.
+    dontUnpack = true;
+    dontFixup = true;
+    nativeBuildInputs = [
+      python3
+      gdk-pixbuf.dev
+    ];
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/lib/pleazyng
+      tar -xzf $src -C $out/lib/pleazyng
+      test -x $out/lib/pleazyng/pleazyng
+      test -f $out/lib/pleazyng/pleazyng.sh
+      chmod +x $out/lib/pleazyng/pleazyng.sh
+      LD_LIBRARY_PATH=${
+        lib.makeLibraryPath [
+          libx11
+          libxext
+          libxrender
+          libxcb
+          fontconfig
+        ]
+      } \
+      python3 ${rebuildPixbuf} $out/lib/pleazyng \
+        --query-tool ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders
+      python3 ${relocateCaches} $out/lib/pleazyng
+      runHook postInstall
+    '';
+  };
+  webkitSource = (builtins.fromJSON (builtins.readFile ./webkit-runtime.json)).${source.arch};
+  webkitHelpers = stdenvNoCC.mkDerivation {
+    pname = "pleazyng-webkit-helpers";
+    version = webkitSource.version;
+    src = fetchurl { inherit (webkitSource) url sha256; };
+    dontUnpack = true;
+    dontFixup = true;
+    nativeBuildInputs = [
+      python3
+      binutils
+      gnutar
+      zstd
+    ];
+    installPhase = ''
+      python3 ${webkitInstaller} --bundle ${bundle}/lib/pleazyng --deb $src \
+        --arch ${source.arch} --root $out --metadata ${./webkit-runtime.json}
+      # FHS merges package /lib into /usr/lib, including the exact Ubuntu
+      # multiarch path compiled into this production WebKit library.
+      mv $out/usr/lib $out/lib
+      mv $out/usr/share $out/share
+      rmdir $out/usr
+    '';
+  };
+in
+buildFHSEnv {
+  pname = "pleazyng";
+  inherit version;
+  passthru = { inherit bundle webkitHelpers; };
+  # The FHS environment keeps the published bundle and launcher together.
+  # It is a compatibility environment, not a security sandbox.
+  targetPkgs =
+    p:
+    let
+      runtime = with p; [
+        bash
+        coreutils
+        gtk3
+        libsecret
+        libepoxy
+        alsa-lib
+        libevdev
+        glib
+        wayland
+        libglvnd
+        libva
+        libvdpau
+        vulkan-loader
+        libdrm
+        mesa
+        libx11
+        libxcb
+        libxext
+        libgbm
+        fontconfig
+        dejavu_fonts
+        shared-mime-info
+        xdg-utils
+        cacert
+        xdg-dbus-proxy
+        webkitHelpers
+      ];
+      closure = p.closureInfo {
+        rootPaths = runtime ++ [
+          bundle
+          p.bubblewrap
+        ];
+      };
+      sandboxBubblewrap = p.writeShellScriptBin "bwrap" ''
+        # The Ubuntu WebKit sandbox does not know about Nix store symlinks.
+        # Expose only its immutable runtime closure, read-only, while retaining
+        # WebKit's namespace, seccomp and broker restrictions.
+        args=(--dir /nix --dir /nix/store)
+        while IFS= read -r path; do
+          args+=(--ro-bind "$path" "$path")
+        done < ${closure}/store-paths
+        exec ${p.bubblewrap}/bin/bwrap "''${args[@]}" "$@"
+      '';
+    in
+    runtime ++ [ sandboxBubblewrap ];
+  runScript = "${bundle}/lib/pleazyng/pleazyng.sh";
+  extraInstallCommands = ''
+    install -Dm644 ${./org.snapetech.pleazyng.desktop} \
+      $out/share/applications/org.snapetech.pleazyng.desktop
+    install -Dm644 ${bundle}/lib/pleazyng/pleazyng.png \
+      $out/share/icons/hicolor/512x512/apps/pleazyng.png
+  '';
+  meta = {
+    description = "Pleazyng media client for Plex, Jellyfin and Emby";
+    homepage = "https://github.com/snapetech-org/pleazyng";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "pleazyng";
+    maintainers = [ lib.maintainers.snapetech ];
+    platforms = builtins.attrNames sources;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/pl/pleazyng-bin/webkit-runtime.json b/pkgs/by-name/pl/pleazyng-bin/webkit-runtime.json
new file mode 100644
index 000000000000..e93f36a7e0d4
--- /dev/null
+++ b/pkgs/by-name/pl/pleazyng-bin/webkit-runtime.json
@@ -0,0 +1,16 @@
+{
+  "arm64": {
+    "version": "2.52.6-0ubuntu0.24.04.1",
+    "url": "https://ports.ubuntu.com/ubuntu-ports/pool/main/w/webkit2gtk/libwebkit2gtk-4.1-0_2.52.6-0ubuntu0.24.04.1_arm64.deb",
+    "sha256": "508f97ca47c45464c0e43480ebe983a0b4b484dd1a76031272f762662943b7c9",
+    "triplet": "aarch64-linux-gnu",
+    "library_sha256": "86165e97505a6c75d53a571bb595f5890d919c7a34cb9f2e0f27a5281f86e526"
+  },
+  "x64": {
+    "version": "2.52.6-0ubuntu0.24.04.1",
+    "url": "https://security.ubuntu.com/ubuntu/pool/main/w/webkit2gtk/libwebkit2gtk-4.1-0_2.52.6-0ubuntu0.24.04.1_amd64.deb",
+    "sha256": "3b3f7e2c36c679fd60392f6526b8c5659d6c5db324ebe792003831dc8108ac03",
+    "triplet": "x86_64-linux-gnu",
+    "library_sha256": "7ef3b4c0ed13fc66ed405e322af087d91401d2a96aca8f2f4cd34876abdb285d"
+  }
+}
