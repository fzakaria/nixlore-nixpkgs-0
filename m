From: "safwannoobcoder" <safwan201125@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waterfox: init at 6.6.17
Date: Fri, 14 Aug 2026 22:58:29 +0000
Message-ID: <552815.patch.ecfa8181683e@nixpkgs.nixlore.dev>
In-Reply-To: <552815@nixpkgs.nixlore.dev>
References: <552815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552815/commits/ecfa8181683ec50a8b2dde96d678e2e0392bfc23
X-GitHub-Login: safwannoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../wa/waterfox-bin-unwrapped/package.nix     | 95 +++++++++++++++++++
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 933ae5a0490d..38ae250ffcc2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25245,6 +25245,12 @@
     github = "saadndm";
     githubId = 88615188;
   };
+  safwannoobcoder = {
+    name = "Safwan";
+    email = "safwan201125@protonmail.com";
+    github = "safwannoobcoder";
+    githubId = 314005612;
+  };
   sagikazarmark = {
     name = "Mark Sagi-Kazar";
     email = "mark.sagikazar@gmail.com";
diff --git a/pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix
new file mode 100644
index 000000000000..ce106fc6d7e8
--- /dev/null
+++ b/pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  alsa-lib,
+  curl,
+  dbus-glib,
+  gtk3,
+  libxtst,
+  libva,
+  pciutils,
+  pipewire,
+  adwaita-icon-theme,
+  patchelfUnstable, # supports --no-clobber-old-sections, needed for Firefox-family relrhack
+}:
+
+let
+  binaryName = "waterfox";
+
+  # Waterfox's CDN only publishes x86_64 and aarch64 Linux tarballs today.
+  mozillaPlatforms = {
+    x86_64-linux = "Linux_x86_64";
+    aarch64-linux = "Linux_aarch64";
+  };
+
+  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  arch = mozillaPlatforms.${stdenv.hostPlatform.system} or throwSystem;
+
+  pname = "waterfox-bin-unwrapped";
+  version = "6.6.17";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://cdn.waterfox.com/waterfox/releases/${version}/${arch}/waterfox-${version}.tar.bz2";
+    hash = "sha256-9nQDEEaHowHif7Oh7+17/r9q3Zl60PPepGWleXy+oiA=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    autoPatchelfHook
+    patchelfUnstable
+  ];
+
+  buildInputs = [
+    gtk3
+    adwaita-icon-theme
+    alsa-lib
+    dbus-glib
+    libxtst
+  ];
+
+  runtimeDependencies = [
+    curl
+    libva.out
+    pciutils
+  ];
+
+  appendRunpaths = [ "${pipewire}/lib" ];
+
+  # Firefox-family binaries use "relrhack" which patches relocations at a fixed
+  # offset; autoPatchelfHook needs this flag or it'll corrupt the binary.
+  patchelfFlags = [ "--no-clobber-old-sections" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib $out/bin
+    cp -r . $out/lib/${pname}-${version}
+    ln -s $out/lib/${pname}-${version}/${binaryName} $out/bin/${binaryName}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit binaryName;
+    applicationName = "Waterfox";
+    libName = "${pname}-${version}";
+  };
+
+  meta = {
+    description = "Firefox-derived web browser focused on privacy and speed (upstream binary release)";
+    homepage = "https://www.waterfox.com";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ safwannoobcoder ];
+    platforms = builtins.attrNames mozillaPlatforms;
+    mainProgram = "waterfox";
+    hydraPlatforms = [ ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
