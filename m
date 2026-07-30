From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amethyst-mod-manager{,-unfree}: init at 2.6.1
Date: Thu, 30 Jul 2026 04:12:26 +0000
Message-ID: <547296.patch.3c4b79821c54@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296/commits/3c4b79821c54267c5ec6b8d1e958ee7a4a8a6349
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gliczy <gliczy.h+nix@gmail.com>
Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 .../amethyst-mod-manager-unfree/package.nix   |   7 +
 .../disable-update-notifications.diff         |  25 +++
 .../am/amethyst-mod-manager/package.nix       | 162 ++++++++++++++++++
 3 files changed, 194 insertions(+)
 create mode 100644 pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix
 create mode 100644 pkgs/by-name/am/amethyst-mod-manager/disable-update-notifications.diff
 create mode 100644 pkgs/by-name/am/amethyst-mod-manager/package.nix

diff --git a/pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix b/pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix
new file mode 100644
index 000000000000..1a7cc5227794
--- /dev/null
+++ b/pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix
@@ -0,0 +1,7 @@
+{
+  _7zz-rar,
+  amethyst-mod-manager,
+}:
+amethyst-mod-manager.override {
+  _7zz = _7zz-rar;
+}
diff --git a/pkgs/by-name/am/amethyst-mod-manager/disable-update-notifications.diff b/pkgs/by-name/am/amethyst-mod-manager/disable-update-notifications.diff
new file mode 100644
index 000000000000..22b5b1c029ac
--- /dev/null
+++ b/pkgs/by-name/am/amethyst-mod-manager/disable-update-notifications.diff
@@ -0,0 +1,25 @@
+diff --git a/src/Utils/ui/config.py b/src/Utils/ui/config.py
+index 1bbc89490..2f9bcf082 100644
+--- a/src/Utils/ui/config.py
++++ b/src/Utils/ui/config.py
+@@ -1864,16 +1864,16 @@ def save_allow_prerelease(value: bool) -> None:
+ 
+ 
+ def load_update_notifications() -> bool:
+-    """Whether to show the app-update banner on startup (default True)."""
++    """Whether to show the app-update banner on startup (default False)."""
+     path = get_ui_config_path()
+     if not path.is_file():
+-        return True
++        return False
+     try:
+         parser = _read_ini(path)
+         return parser.getboolean(_UPDATES_SECTION, "update_notifications",
+-                                 fallback=True)
++                                 fallback=False)
+     except Exception:
+-        return True
++        return False
+ 
+ 
+ def save_update_notifications(value: bool) -> None:
diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
new file mode 100644
index 000000000000..81614a26980a
--- /dev/null
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -0,0 +1,162 @@
+{
+  _7zz,
+  bash,
+  bubblewrap,
+  cabextract,
+  curl,
+  fetchFromGitHub,
+  ffmpeg-headless,
+  fuse-overlayfs,
+  glib,
+  lib,
+  libarchive,
+  me3,
+  meson,
+  ninja,
+  nix-update-script,
+  python3Packages,
+  qt6,
+  rustPlatform,
+  umu-launcher,
+  util-linux,
+  vgmstream,
+  winetricks,
+  withLoot ? true,
+  xdg-utils,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "amethyst-mod-manager";
+  version = "2.6.1";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "ChrisDKN";
+    repo = "Amethyst-Mod-Manager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WBJD122Mff9BTqmSWtVTNAwDLQmnChq/fPNLoJsVZzQ=";
+  };
+
+  patches = [
+    ./disable-update-notifications.diff
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      # requirements-vendor.txt
+      py7zr
+      pillow
+      lz4
+      zstandard
+      requests
+      pyyaml
+      keyring
+      jeepney
+      msgpack
+      bsdiff4
+      cryptography
+      secretstorage
+      certifi
+      xxhash
+      # base
+      pyside6
+    ]
+    ++ lib.optional withLoot libloot;
+
+  postPatch = ''
+    patchShebangs src/version.py
+
+    substituteInPlace amethyst-mod-manager amethyst-mod-manager-cli \
+        --replace-fail "exec python3" "exec ${python3Packages.python.interpreter}"
+
+    # amethyst_filegraph
+    install "$amethyst_filegraph"/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so
+
+    # get_tools_dir
+    substituteInPlace src/Utils/wine/protontricks.py \
+        --replace-fail '_get_tools_dir() / "winetricks"' 'Path("${lib.getExe winetricks}")' \
+        --replace-fail '_get_tools_dir() / "cabextract"' 'Path("${lib.getExe cabextract}")'
+
+    # --nxm %u
+    substituteInPlace src/Nexus/nxm_handler.py \
+        --replace-fail \
+            "f'{cls._quote_if_needed(exe)} {cls._quote_if_needed(script)} --nxm %u'" \
+            "'amethyst-mod-manager --nxm %u'"
+  '';
+
+  runtimeInputs = [
+    _7zz
+    bash
+    bubblewrap # bwrap
+    curl
+    ffmpeg-headless
+    fuse-overlayfs # non-nixos
+    glib # gio, gdbus
+    libarchive # bsdtar
+    me3
+    umu-launcher # umu-run
+    util-linux # flock, ionice, mountpoint
+    vgmstream # vgmstream-cli
+    xdg-utils # xdg-open, xdg-mime, xdg-settings
+  ];
+
+  dontWrapQtApps = true;
+
+  postFixup = ''
+    makeWrapperArgs+=(
+        --prefix PYTHONPATH : "$program_PYTHONPATH"
+        --suffix PATH : ${lib.escapeShellArg (lib.makeBinPath finalAttrs.runtimeInputs)}
+    )
+    wrapQtApp $out/bin/amethyst-mod-manager "''${makeWrapperArgs[@]}"
+    wrapProgram $out/bin/amethyst-mod-manager-cli "''${makeWrapperArgs[@]}"
+    rm -r $out/share/metainfo
+  '';
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "cli"
+    "run_qt"
+  ];
+
+  __structuredAttrs = true;
+
+  amethyst_filegraph = rustPlatform.buildRustPackage {
+    inherit (finalAttrs) src;
+    pname = "amethyst-filegraph";
+    version = "0.1.0";
+    sourceRoot = "${finalAttrs.src.name}/native/amethyst_filegraph";
+    cargoHash = "sha256-PGyUuwwU44/0lHfHEipgi5TxGyXbdDPar/mDqHLFsgM=";
+  };
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "amethyst_filegraph"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Linux native mod manager for a variety of games";
+    homepage = "https://github.com/ChrisDKN/Amethyst-Mod-Manager";
+    changelog = "https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/${finalAttrs.src.tag}/Changelog.txt";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ RoGreat ];
+    mainProgram = "amethyst-mod-manager";
+    platforms = lib.platforms.linux;
+  };
+})
