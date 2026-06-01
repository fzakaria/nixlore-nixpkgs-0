From: "0x4bs3nt" <hi@4bs3nt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] athas: init at 0.7.2
Date: Mon, 01 Jun 2026 21:17:05 +0000
Message-ID: <526872.patch.b7b7f3d47e3c@nixpkgs.nixlore.dev>
In-Reply-To: <526872@nixpkgs.nixlore.dev>
References: <526872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526872/commits/b7b7f3d47e3c8fc3393aa8c0fd2e87140c8db546
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast and extensible code editor, wrapped from the upstream prebuilt
Linux release tarball (x86_64 and aarch64) since it bundles a CEF/Chromium
runtime that is impractical to build from source in nixpkgs.

https://github.com/athasdev/athas
---
 maintainers/maintainer-list.nix   |   6 ++
 pkgs/by-name/at/athas/package.nix | 165 ++++++++++++++++++++++++++++++
 2 files changed, 171 insertions(+)
 create mode 100644 pkgs/by-name/at/athas/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 923a945becb7..310f6e184b5e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -106,6 +106,12 @@
     githubId = 9675338;
     keys = [ { fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D"; } ];
   };
+  _0x4bs3nt = {
+    email = "hi@4bs3nt.com";
+    name = "4bs3nt";
+    github = "0x4bs3nt";
+    githubId = 100233775;
+  };
   _0x5a4 = {
     email = "bej86nug@hhu.de";
     name = "0x5a4";
diff --git a/pkgs/by-name/at/athas/package.nix b/pkgs/by-name/at/athas/package.nix
new file mode 100644
index 000000000000..13dbbbd3d8ac
--- /dev/null
+++ b/pkgs/by-name/at/athas/package.nix
@@ -0,0 +1,165 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+  wrapGAppsHook3,
+  nix-update-script,
+  glib,
+  gtk3,
+  gdk-pixbuf,
+  cairo,
+  pango,
+  atk,
+  at-spi2-core,
+  nss,
+  nspr,
+  dbus,
+  cups,
+  expat,
+  zlib,
+  xz,
+  alsa-lib,
+  libxkbcommon,
+  libgbm,
+  mesa,
+  libGL,
+  libdrm,
+  fontconfig,
+  freetype,
+  systemdLibs,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
+  libxrender,
+  libxcursor,
+  libxi,
+  libxtst,
+  libxscrnsaver,
+  libxshmfence,
+}:
+
+let
+  # Prebuilt Linux release tarballs published by upstream. Athas bundles a
+  # CEF/Chromium runtime, so building from source in nixpkgs is impractical;
+  # the release artifacts are wrapped instead.
+  sources = {
+    x86_64-linux = {
+      arch = "x86_64";
+      hash = "sha256-0E+N59njEy3n3QAnUTBTH3p5fELFEnt/caBAOshiT+Y=";
+    };
+    aarch64-linux = {
+      arch = "aarch64";
+      hash = "sha256-kRGg6rWkB6xE+y8K8qn9xouAklixSHODOXc1bPdGcXE=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "athas: unsupported system ${stdenv.hostPlatform.system}");
+
+  runtimeLibs = [
+    glib
+    gtk3
+    gdk-pixbuf
+    cairo
+    pango
+    atk
+    at-spi2-core
+    nss
+    nspr
+    dbus
+    cups
+    expat
+    zlib
+    xz
+    alsa-lib
+    libxkbcommon
+    libgbm
+    mesa
+    libGL
+    libdrm
+    fontconfig
+    freetype
+    systemdLibs
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxrender
+    libxcursor
+    libxi
+    libxtst
+    libxscrnsaver
+    libxshmfence
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "athas";
+  version = "0.7.2";
+
+  src = fetchurl {
+    url = "https://github.com/athasdev/athas/releases/download/v${finalAttrs.version}/Athas_${finalAttrs.version}_linux-${source.arch}.tar.gz";
+    inherit (source) hash;
+  };
+
+  sourceRoot = "athas.app";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = runtimeLibs;
+
+  dontWrapGApps = true;
+
+  # chrome-sandbox needs a setuid bit that the Nix store cannot provide; the
+  # launcher runs with --no-sandbox, so Vulkan is disabled and skipped during
+  # autoPatchelf too.
+  autoPatchelfIgnoreMissingDeps = [ "libvulkan.so.1" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec $out/lib $out/share
+    cp -r libexec/. $out/libexec/
+    cp -r lib/. $out/lib/
+    cp -r share/. $out/share/
+
+    makeWrapper $out/libexec/athas $out/bin/athas \
+      --add-flags "--no-sandbox --ozone-platform=x11 --disable-vulkan --disable-features=Vulkan" \
+      --prefix LD_LIBRARY_PATH : "$out/libexec:${lib.makeLibraryPath runtimeLibs}" \
+      "''${gappsWrapperArgs[@]}"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast and extensible code editor";
+    homepage = "https://github.com/athasdev/athas";
+    changelog = "https://github.com/athasdev/athas/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ _0x4bs3nt ];
+    mainProgram = "athas";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
