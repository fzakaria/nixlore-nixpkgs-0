From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rayforge: init at 1.11.2
Date: Mon, 21 Sep 2026 11:48:02 +0000
Message-ID: <565514.patch.76e4491b2c65@nixpkgs.nixlore.dev>
In-Reply-To: <565514@nixpkgs.nixlore.dev>
References: <565514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565514/commits/76e4491b2c65d0c9439bb8f2f49b043632e57372
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rayforge is a 2D CAD and G-code sender for GRBL, Marlin, Ruida and
Smoothieware based laser cutters and engravers, built with GTK4 and
libadwaita.

The four Python libraries it needs that were missing from Nixpkgs
(asyncudp, raygeo, ruida-pa and vtracer) are added in the preceding
commits of this pull request.

https://github.com/barebaric/rayforge

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ra/rayforge/package.nix | 138 +++++++++++++++++++++++++++
 1 file changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/ra/rayforge/package.nix

diff --git a/pkgs/by-name/ra/rayforge/package.nix b/pkgs/by-name/ra/rayforge/package.nix
new file mode 100644
index 000000000000..3454bd240ac8
--- /dev/null
+++ b/pkgs/by-name/ra/rayforge/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  desktop-file-utils,
+  glib,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  librsvg,
+  shared-mime-info,
+  wrapGAppsHook4,
+  xvfb-run,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "rayforge";
+  version = "1.11.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "barebaric";
+    repo = "rayforge";
+    tag = finalAttrs.version;
+    hash = "sha256-7aWfU73PipmHkovCZEyBIK+CV3PAGGP/yKmTaYnDqrY=";
+  };
+
+  # setuptools-git-versioning derives the version from a git repository, which
+  # the release tarball does not carry, so hardcode it instead.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools >= 40.9.0", "setuptools-git-versioning"' '"setuptools >= 40.9.0"' \
+      --replace-fail 'dynamic = ["version", "dependencies"]' 'version = "${finalAttrs.version}"
+    dynamic = ["dependencies"]'
+  '';
+
+  # requirements.txt pins every dependency to an exact version.
+  pythonRelaxDeps = true;
+
+  # cv2 comes from opencv4, whose dist-info is named "opencv". Spelled with an
+  # underscore to match requirements.txt verbatim: the hook greps Requires-Dist
+  # literally and does not normalise the name.
+  pythonRemoveDeps = [ "opencv_python" ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    gobject-introspection
+    shared-mime-info
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    librsvg
+  ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    asyncudp
+    blinker
+    ezdxf
+    gitpython
+    numpy
+    opencv4
+    platformdirs
+    pluggy
+    pycairo
+    pygobject3
+    pymupdf
+    pyopengl
+    pyopengl-accelerate
+    pypdf
+    pyserial
+    pyvips
+    pyyaml
+    raygeo
+    ruida-pa
+    scipy
+    semver
+    svgelements
+    trimesh
+    vtracer
+    websockets
+    zeroconf
+  ];
+
+  nativeCheckInputs = [
+    xvfb-run
+  ]
+  ++ (with python3Packages; [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-mock
+  ]);
+
+  # rayforge.config creates its log and config directories at import time.
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export GSK_RENDERER=cairo
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    xvfb-run -s '-screen 0 1280x1024x24' pytest
+    runHook postCheck
+  '';
+
+  # Upstream's addopts already excludes the "ui" and "stress" marks, which need
+  # a graphical environment and a real GTK event loop.
+
+  pythonImportsCheck = [ "rayforge" ];
+
+  # Prevent double wrapping.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "2D CAD and G-code sender for laser cutters and engravers";
+    homepage = "https://github.com/barebaric/rayforge";
+    changelog = "https://github.com/barebaric/rayforge/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "rayforge";
+    maintainers = with lib.maintainers; [ kanagawamarcos ];
+    platforms = lib.platforms.linux;
+  };
+})
