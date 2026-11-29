From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sc-controller_1: init at 1.1.0
Date: Sun, 29 Nov 2026 12:11:51 +0000
Message-ID: <595005.patch.8d34dd21988a@nixpkgs.nixlore.dev>
In-Reply-To: <595005@nixpkgs.nixlore.dev>
References: <595005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595005/commits/8d34dd21988a6573770e86ae8999d1de1c106ec2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sc/sc-controller_1/package.nix | 120 ++++++++++++++++++++
 1 file changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/sc/sc-controller_1/package.nix

diff --git a/pkgs/by-name/sc/sc-controller_1/package.nix b/pkgs/by-name/sc/sc-controller_1/package.nix
new file mode 100644
index 000000000000..e7adb315aa9f
--- /dev/null
+++ b/pkgs/by-name/sc/sc-controller_1/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook4,
+  gettext,
+  gtk4,
+  gobject-introspection,
+  librsvg,
+  bluez,
+  linuxHeaders,
+  libx11,
+  libxext,
+  libxfixes,
+  libusb1,
+  udev,
+  udevCheckHook,
+  gtk4-layer-shell,
+  xinput,
+  zlib,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "sc-controller";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "C0rn3j";
+    repo = "sc-controller";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DmmjUV1GFVPjZtjc025NjYEedD2OBXJTD09HDArVs7s=";
+  };
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    gettext
+    gobject-introspection
+    udevCheckHook
+  ];
+
+  buildInputs = [
+    gtk4
+    gtk4-layer-shell
+    librsvg
+    zlib
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      evdev
+      pycairo
+      pygobject3
+      pylibacl
+      vdf
+      ioctl-opt
+    ]
+    ++ [
+      python3Packages.libusb1
+    ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  postPatch = ''
+    substituteInPlace scc/paths.py --replace-fail sys.prefix "'$out'"
+    substituteInPlace scc/i18n.py --replace-fail 'Path(sys.prefix)' "Path('$out')"
+    substituteInPlace scc/uinput.py --replace-fail /usr/include ${linuxHeaders}/include
+    substituteInPlace scc/device_monitor.py --replace-fail 'find_library("bluetooth")' "'libbluetooth.so.3'"
+  '';
+
+  env.LD_LIBRARY_PATH = lib.makeLibraryPath [
+    gtk4-layer-shell
+    libx11
+    libxext
+    libxfixes
+    libusb1
+    udev
+    bluez
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      --prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH"
+      # scc finds its own programs and xinput through PATH
+      --prefix PATH : "$out/bin:${lib.makeBinPath [ xinput ]}"
+    )
+  '';
+
+  preCheck = ''
+    # Fix for tests not finding native libraries
+    ln -s $out/${python3Packages.python.sitePackages}/*.so -t .
+  '';
+
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://github.com/C0rn3j/sc-controller";
+    # donations: https://www.patreon.com/kozec
+    description = "User-mode driver and GUI for Steam Controller and other controllers";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      iedame
+      rnhmjoj
+    ];
+  };
+})
