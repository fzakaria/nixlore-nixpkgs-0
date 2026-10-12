From: "lethargii" <l.sevault@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] android-tv-remote: init at 1.1.3
Date: Mon, 12 Oct 2026 13:46:24 +0000
Message-ID: <573204.patch.fd49df2b8a9c@nixpkgs.nixlore.dev>
In-Reply-To: <573204@nixpkgs.nixlore.dev>
References: <573204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573204/commits/fd49df2b8a9c237a5f826e4b51e6dbb639ed92c4
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-tv-remote/package.nix | 96 +++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/an/android-tv-remote/package.nix

diff --git a/pkgs/by-name/an/android-tv-remote/package.nix b/pkgs/by-name/an/android-tv-remote/package.nix
new file mode 100644
index 000000000000..0b42ea86ae2e
--- /dev/null
+++ b/pkgs/by-name/an/android-tv-remote/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+  wrapGAppsHook4,
+  libadwaita,
+  gobject-introspection,
+  python3,
+  python3Packages,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "android-tv-remote";
+  version = "1.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "erenseymen";
+    repo = "android-tv-remote";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-oGSDMGpOvIt1NFBx6g1dLtoCJBBQi+3Yl7g+XvIcRn8=";
+  };
+
+  __structuredAttrs = true;
+
+  scrcpy-server = fetchurl {
+    url = "https://github.com/Genymobile/scrcpy/releases/download/v3.1/scrcpy-server-v3.1";
+    hash = "sha256-lY8JRKYvI7HzOhbp6xSETBoEuILKF1pzjBbSPLIrhsA=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/gnome_adb_tv_remote/ui/ui_utils.py \
+    --replace-fail 'return os.path.abspath(os.path.join(os.path.dirname(__file__), "../../../data/icons/material"))' \
+    'return "${placeholder "out"}/share/io.github.erenseymen.android-tv-remote/icons/material"'
+    substituteInPlace src/gnome_adb_tv_remote/core/scrcpy_controller.py \
+    --replace-fail 'Path("/app/share/scrcpy/scrcpy-server"),  # Flatpak' \
+    'Path("${placeholder "out"}/share/scrcpy/scrcpy-server"),'
+  '';
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    gobject-introspection
+  ];
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pygobject3
+    pyasn1
+    rsa
+    psutil
+    adb-shell
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postInstall = ''
+    # Les icônes sont installées par setup.py dans un chemin que GTK n' parcourt pas.
+    # On les recopie dans hicolor, le thème de fallback.
+    mkdir -p $out/share/icons/hicolor/scalable/actions
+    cp $out/share/io.github.erenseymen.android-tv-remote/icons/material/*.svg \
+       $out/share/icons/hicolor/scalable/actions/
+    install -Dm644 ${finalAttrs.scrcpy-server} $out/share/scrcpy/scrcpy-server
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/tv-remote --help > /dev/null
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "A GTK-based remote control for Android TV devices";
+    homepage = "https://github.com/erenseymen/android-tv-remote";
+    maintainers = with lib.maintainers; [ lethargii ];
+    changelog = "https://github.com/erenseymen/android-tv-remote/releases";
+    license = lib.licenses.gpl3;
+    mainProgram = "tv-remote";
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryFirmware
+    ];
+  };
+})
