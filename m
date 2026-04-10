From: "Code Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.janim: init at 4.1.0
Date: Fri, 10 Apr 2026 18:23:39 +0000
Message-ID: <508707.patch.bcd3d060474b@nixpkgs.nixlore.dev>
In-Reply-To: <508707@nixpkgs.nixlore.dev>
References: <508707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508707/commits/bcd3d060474b3f76f25a4fd36bca7ab2058ecf1c
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JAnim is a programmatic animation engine for creating precise and smooth
animations with real-time preview. Inspired by manim (3Blue1Brown's engine).
- Homepage: https://github.com/jkjkil4/JAnim
- GUI support via PySide6/Qt6 (optional, enabled by default)
- ffmpeg in PATH for render output
- Qt wrapper args forwarded through makeWrapperArgs (dontWrapQtApps pattern)
- 38 non-GL unit tests enabled; render/example tests excluded (require OpenGL
  context and pre-generated reference images)
- psutil.sensors_battery patched in preCheck (reads /sys, unavailable in sandbox)

Added instable (code-instable on github) as maintainer (new nixpkgs contributor).
---
 maintainers/maintainer-list.nix               |   5 +
 .../python-modules/janim/default.nix          | 175 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   7 +
 3 files changed, 187 insertions(+)
 create mode 100644 pkgs/development/python-modules/janim/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1c3f745e0065..bbd61d89c0d2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11516,6 +11516,11 @@
     name = "Andrew Plaza";
     keys = [ { fingerprint = "843D 72A9 EB79 A869 2C58  5B3A E773 8A7A 0F5C DB89"; } ];
   };
+  instable = {
+    github = "code-instable";
+    githubId = 68656923;
+    name = "Code Instable";
+  };
   Intuinewin = {
     email = "antoinelabarussias@gmail.com";
     github = "Intuinewin";
diff --git a/pkgs/development/python-modules/janim/default.nix b/pkgs/development/python-modules/janim/default.nix
new file mode 100644
index 000000000000..0cec67c75a41
--- /dev/null
+++ b/pkgs/development/python-modules/janim/default.nix
@@ -0,0 +1,175 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  stdenv,
+  # build-system
+  flit-core,
+  # dependencies
+  attrs,
+  numpy,
+  pyquaternion,
+  colour,
+  rich,
+  moderngl,
+  pyopengl,
+  tqdm,
+  psutil,
+  skia-pathops,
+  fonttools,
+  freetype-py,
+  pillow,
+  svgelements,
+  typst,
+  # optional-dependencies (gui)
+  enableGui ? true,
+  pyside6,
+  qdarkstyle,
+  beautifulsoup4,
+  sounddevice,
+  wrapQtAppsHook,
+  qtbase,
+  # optional-dependencies (test)
+  opencv4,
+  coverage,
+  # tests
+  pytestCheckHook,
+  # runtime
+  ffmpeg,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "janim";
+  version = "4.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "jkjkil4";
+    repo = "JAnim";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QUsuy2oFNqmRDVjJew8OxYZny3/qBJHfmBG8SCjOPkM=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies =
+    [
+      attrs
+      numpy
+      pyquaternion
+      colour
+      rich
+      moderngl
+      pyopengl
+      tqdm
+      psutil
+      skia-pathops
+      fonttools
+      freetype-py
+      pillow
+      svgelements
+      typst
+    ]
+    ++ lib.optionals enableGui ([
+        pyside6
+        qdarkstyle
+        beautifulsoup4
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        sounddevice
+      ]);
+
+  # PySide6 pulls in Qt6 libraries that need plugin paths (platforms,
+  # imageformats, etc.) set via environment variables.  wrapQtAppsHook
+  # normally does this by wrapping every executable it finds, but
+  # buildPythonPackage already wraps scripts with its own Python-aware
+  # wrapper.  Two competing wrappers cause double-wrapping and broken
+  # shebangs.  Setting dontWrapQtApps = true disables the automatic Qt
+  # wrapping and instead we forward the qtWrapperArgs (which contain
+  # QT_PLUGIN_PATH, QML2_IMPORT_PATH, XDG_DATA_DIRS, etc.) into the
+  # Python makeWrapper call via makeWrapperArgs.
+  nativeBuildInputs = lib.optionals enableGui [
+    wrapQtAppsHook
+  ];
+  buildInputs = lib.optionals enableGui [
+    qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  optional-dependencies = {
+    gui =
+      [
+        pyside6
+        qdarkstyle
+        beautifulsoup4
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        sounddevice
+      ];
+    test = [
+      opencv4
+      coverage
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  doCheck = true;
+  pytestFlagsArray = [
+    "test/utils"
+    "test/component"
+    "test/items"
+    "test/anims"
+    # test/examples excluded: needs pre-generated reference PNGs and an OpenGL context
+  ];
+
+  preCheck = ''
+    cat > conftest.py << 'EOF'
+    import unittest.mock
+    import psutil
+    # psutil.sensors_battery() reads /sys/class/power_supply which is
+    # unavailable in the Nix sandbox; patch it before janim.utils.config loads
+    psutil.sensors_battery = unittest.mock.Mock(return_value=None)
+    EOF
+  '';
+
+  pythonImportsCheck = ["janim"];
+
+  makeWrapperArgs =
+    [
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath [ffmpeg])
+    ]
+    ++ lib.optionals enableGui [
+      # Splice in the Qt wrapper arguments so that the single Python
+      # wrapper also carries the QT_PLUGIN_PATH and friends that Qt
+      # needs at runtime.
+      "\${qtWrapperArgs[@]}"
+    ];
+
+  meta = {
+    description = "Programmatic animation engine for creating precise and smooth animations with real-time feedback";
+    longDescription = ''
+      JAnim is a programmatic animation engine for creating precise and smooth
+      animations.  It supports real-time editing, live preview, and a wide range
+      of other rich features.  Inspired by manim (3Blue1Brown's animation engine).
+    '';
+    homepage = "https://github.com/jkjkil4/JAnim";
+    documentation = "https://janim.rtfd.io";
+    changelog = "https://github.com/jkjkil4/JAnim/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      instable
+    ];
+    mainProgram = "janim";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index edda4a85e58f..bd1d70478e45 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7791,6 +7791,13 @@ self: super: with self; {
 
   jamo = callPackage ../development/python-modules/jamo { };
 
+  janim = callPackage ../development/python-modules/janim {
+    inherit (pkgs.qt6) wrapQtAppsHook qtbase;
+    pyquaternion = pyquaternion.overridePythonAttrs {
+      doCheck = false;
+    };
+  };
+
   janus = callPackage ../development/python-modules/janus { };
 
   jaraco-abode = callPackage ../development/python-modules/jaraco-abode { };
