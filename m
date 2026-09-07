From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-browser: init at 0.8.0
Date: Mon, 07 Sep 2026 16:27:31 +0000
Message-ID: <560940.patch.0a29578baf3e@nixpkgs.nixlore.dev>
In-Reply-To: <560940@nixpkgs.nixlore.dev>
References: <560940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560940/commits/0a29578baf3e92f19474d84f5cc0692b1640b7a0
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-browser/package.nix | 158 +++++++++++++++++++
 1 file changed, 158 insertions(+)
 create mode 100644 pkgs/by-name/te/terminal-browser/package.nix

diff --git a/pkgs/by-name/te/terminal-browser/package.nix b/pkgs/by-name/te/terminal-browser/package.nix
new file mode 100644
index 000000000000..7ae62c94b072
--- /dev/null
+++ b/pkgs/by-name/te/terminal-browser/package.nix
@@ -0,0 +1,158 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libdrm,
+  libgbm,
+  libGL,
+  libpulseaudio,
+  libxkbcommon,
+  libxshmfence,
+  nspr,
+  nss,
+  pango,
+  systemd,
+  wayland,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxi,
+  libxrandr,
+  libxrender,
+  libxscrnsaver,
+  libxtst,
+}:
+
+let
+  sources = {
+    x86_64-linux = {
+      platform = "linux-x64";
+      hash = "sha256-99VhKMCepIE/fNN0uyIAnwwLr2QWmhcLy3DapjY9MSQ=";
+    };
+
+    aarch64-linux = {
+      platform = "linux-arm64";
+      hash = "sha256-LESPm8BD0Hid76kwX1v4TFnyYm5DFY8iAMJHQSsxmN8=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "terminal-browser: unsupported system ${stdenv.hostPlatform.system}");
+
+  runtimeLibraries = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    libdrm
+    libgbm
+    libGL
+    libpulseaudio
+    libxkbcommon
+    libxshmfence
+    nspr
+    nss
+    pango
+    systemd
+    wayland
+    libx11
+    libxcb
+    libxcomposite
+    libxcursor
+    libxdamage
+    libxext
+    libxfixes
+    libxi
+    libxrandr
+    libxrender
+    libxscrnsaver
+    libxtst
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "terminal-browser";
+  version = "0.8.0";
+
+  src = fetchurl {
+    url = "https://github.com/zenbu-labs/terminal-browser/releases/download/v${finalAttrs.version}/terminal-browser-${source.platform}.tar.gz";
+    inherit (source) hash;
+  };
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = runtimeLibraries;
+
+  runtimeDependencies = runtimeLibraries;
+
+  sourceRoot = "terminal-browser";
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/terminal-browser" "$out/bin"
+
+    cp -R . "$out/lib/terminal-browser"
+
+    # The upstream Electron archive contains a setuid sandbox helper.
+    # Setuid permissions cannot be represented in the Nix store so Chromium
+    # can use the unprivileged user-namespace sandbox instead.
+    rm -f "$out/lib/terminal-browser/electron/chrome-sandbox"
+
+    runHook postInstall
+  '';
+
+  # Some Electron/Chromium libraries are loaded dynamically rather than
+  # appearing as DT_NEEDED entries.
+  postFixup = ''
+    makeWrapper "$out/lib/terminal-browser/bin/terminal-browser" "$out/bin/terminal-browser" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibraries}"
+  '';
+
+  meta = {
+    description = "Browser that runs directly inside your terminal";
+    homepage = "https://github.com/zenbu-labs/terminal-browser";
+    changelog = "https://github.com/zenbu-labs/terminal-browser/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "terminal-browser";
+    platforms = builtins.attrNames sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ louis-thevenet ];
+  };
+})
