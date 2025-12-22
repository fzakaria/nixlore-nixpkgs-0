From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] cavasik: init at 3.2.0
Date: Mon, 22 Dec 2025 03:01:55 +0000
Message-ID: <473151.patch.938698de623e@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/938698de623e107fbcb7bfb7ef69403dfa3f3493
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4bdef930ac56394123db9a846a310397bac1df45)
---
 pkgs/by-name/ca/cavasik/package.nix | 83 +++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/ca/cavasik/package.nix

diff --git a/pkgs/by-name/ca/cavasik/package.nix b/pkgs/by-name/ca/cavasik/package.nix
new file mode 100644
index 000000000000..6b28bd7753bb
--- /dev/null
+++ b/pkgs/by-name/ca/cavasik/package.nix
@@ -0,0 +1,83 @@
+{
+  cava,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gobject-introspection,
+  gst_all_1,
+  gtk4,
+  lib,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  python3Packages,
+  wrapGAppsHook4,
+}:
+
+let
+  pname = "cavasik";
+  version = "3.2.0";
+in
+python3Packages.buildPythonApplication {
+  inherit pname version;
+
+  pyproject = false; # Built with meson
+
+  src = fetchFromGitHub {
+    owner = "TheWisker";
+    repo = "Cavasik";
+    tag = "v${version}";
+    hash = "sha256-O8rFtqzmDktXKF3219RAo1yxqjfPm1qkHhAyoT7N8AU=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/cava.py \
+      --replace-fail '"cava"' '"${lib.getExe cava}"'
+  '';
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gst_all_1.gstreamer
+    gtk4
+    libadwaita
+  ];
+
+  dependencies = with python3Packages; [
+    pycairo
+    pydbus
+    pygobject3
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    meson test --print-errorlog
+
+    runHook postCheck
+  '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(''${gappsWrapperArgs[@]})
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Audio visualizer based on CAVA with extended capabilities";
+    mainProgram = "cavasik";
+    homepage = "https://github.com/TheWisker/Cavasik";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ starryreverie ];
+  };
+}
