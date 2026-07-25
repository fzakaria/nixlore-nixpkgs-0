From: =?utf-8?q?C=C3=A9dric_Prezelin?= <cedric.prezelin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.mediapipe: init at 1.0.1
Date: Sat, 25 Jul 2026 23:34:35 +0000
Message-ID: <545786.patch.c96edb1803c6@nixpkgs.nixlore.dev>
In-Reply-To: <545786@nixpkgs.nixlore.dev>
References: <545786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545786/commits/c96edb1803c6f13f4c3c1d31e0b9064ab26769fb
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../mediapipe/bazel-output-base.patch         |  23 ++
 .../python-modules/mediapipe/default.nix      | 245 ++++++++++++++++++
 .../python-modules/mediapipe/nix-build.patch  | 105 ++++++++
 .../mediapipe/xnnpack-python.patch            |  14 +
 pkgs/top-level/python-packages.nix            |   2 +
 5 files changed, 389 insertions(+)
 create mode 100644 pkgs/development/python-modules/mediapipe/bazel-output-base.patch
 create mode 100644 pkgs/development/python-modules/mediapipe/default.nix
 create mode 100644 pkgs/development/python-modules/mediapipe/nix-build.patch
 create mode 100644 pkgs/development/python-modules/mediapipe/xnnpack-python.patch

diff --git a/pkgs/development/python-modules/mediapipe/bazel-output-base.patch b/pkgs/development/python-modules/mediapipe/bazel-output-base.patch
new file mode 100644
index 000000000000..a2f56274a933
--- /dev/null
+++ b/pkgs/development/python-modules/mediapipe/bazel-output-base.patch
@@ -0,0 +1,23 @@
+diff --git a/setup.py b/setup.py
+index 1e0a9c3..a7551e6 100644
+--- a/setup.py
++++ b/setup.py
+@@ -158,5 +158,18 @@
+ def _invoke_shell_command(shell_commands):
+   """Invokes shell command from the list of arguments."""
++  if shell_commands[0] == 'bazel':
++    shell_commands[1:1] = [
++        '--output_base=' + os.environ['bazelOut'],
++        '--output_user_root=' + os.environ['bazelUserRoot'],
++    ]
++    shell_commands.extend([
++        '--python_path=' + os.environ['PYTHON_BIN_PATH'],
++        '--registry=file://@registry@',
++        '--override_repository=llvm-raw=@llvmSrc@',
++        '--repo_env=JAVA_HOME=' + os.environ['JAVA_HOME'],
++        '--repo_env=HERMETIC_PYTHON_VERSION=@hermeticPythonVersion@',
++    ])
++
+   print('Invoking:', shlex.join(shell_commands))
+   try:
+     subprocess.run(shell_commands, check=True)
diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
new file mode 100644
index 000000000000..c7f16225bd68
--- /dev/null
+++ b/pkgs/development/python-modules/mediapipe/default.nix
@@ -0,0 +1,245 @@
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  bazel_7,
+  buildBazelPackage,
+  buildPythonPackage,
+  fetchFromGitHub,
+  jdk_headless,
+  libglvnd,
+  opencv4,
+  patchelf,
+  python,
+  setuptools,
+  wheel,
+  absl-py,
+  certifi,
+  flatbuffers,
+  matplotlib,
+  nukeReferences,
+  numpy,
+  opencv-contrib-python,
+  perl,
+  sounddevice,
+}:
+
+let
+  pname = "mediapipe";
+  version = "1.0.1";
+  # MediaPipe 1.0.1 only ships hermetic dependency locks through Python 3.12.
+  # PYTHON_BIN_PATH still selects the interpreter and ABI used for the wheel.
+  hermeticPythonVersion = "3.12";
+  pythonTag = "cp${lib.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
+  wheelPlatformTag = "linux_${stdenv.hostPlatform.parsed.cpu.name}";
+
+  src = fetchFromGitHub {
+    owner = "google-ai-edge";
+    repo = "mediapipe";
+    rev = "02d83cb8eb451099dfb24c02a8784ed996a1710c";
+    hash = "sha256-YWUvyS5+xBej4qQTP2XA44OKXyaV5JZgVIELdqvcFcI=";
+  };
+
+  registry = fetchFromGitHub {
+    owner = "bazelbuild";
+    repo = "bazel-central-registry";
+    rev = "00fcec28592ebb759fbfa229e91b76ca6ffd4886";
+    hash = "sha256-WDgW1nK8aY4jhje244czmVuxNOnKZkhbpDmq6M8SHfM=";
+  };
+
+  llvmSrc = fetchFromGitHub {
+    owner = "llvm";
+    repo = "llvm-project";
+    rev = "909041e4802c4b9a2223ca04099f35bf1dbbd460";
+    hash = "sha256-qKSAIW3eVXJILCkIBsCdTKIBvLfTRZ4rt/24gYSz4GY=";
+    # The GitHub archive changes when LLVM's dynamic Git abbreviation length changes.
+    forceFetchGit = true;
+    # Bazel requires a repository marker and a root package for //:WORKSPACE.
+    postFetch = "touch $out/BUILD $out/WORKSPACE";
+  };
+
+  bazelTargets = [
+    "//mediapipe/tasks/c:libmediapipe.so"
+    "//mediapipe/tasks/metadata:image_segmenter_metadata_schema_py"
+    "//mediapipe/tasks/metadata:metadata_schema_py"
+    "//mediapipe/tasks/metadata:object_detector_metadata_schema_py"
+    "//mediapipe/tasks/metadata:schema_py"
+  ];
+
+  bazelBuild = buildBazelPackage {
+    name = "${pname}-${version}-wheel";
+    inherit src;
+
+    bazel = bazel_7;
+    removeLocal = false;
+    removeRulesCC = false;
+
+    # TODO: remove these release-specific compatibility patches when upstream's
+    # build supports an offline Nix toolchain without source-tree rewrites.
+    patches = [
+      ./bazel-output-base.patch
+      ./nix-build.patch
+    ];
+
+    postPatch = ''
+      rm .bazelversion
+      substituteInPlace setup.py \
+        --replace-fail "@version@" "${version}" \
+        --replace-fail "@registry@" "${registry}" \
+        --replace-fail "@llvmSrc@" "${llvmSrc}" \
+        --replace-fail "@hermeticPythonVersion@" "${hermeticPythonVersion}"
+      substituteInPlace third_party/opencv_linux.BUILD \
+        --replace-fail "@opencv4@" "${opencv4}"
+      substituteInPlace WORKSPACE \
+        --replace-fail "@opencv4@" "${opencv4}"
+      rm -rf mediapipe/tasks/c/prebuilts
+    '';
+
+    nativeBuildInputs = [
+      perl
+      python
+      setuptools
+      wheel
+    ];
+
+    buildInputs = [
+      libglvnd
+      opencv4
+    ];
+
+    PYTHON_BIN_PATH = python.interpreter;
+    JAVA_HOME = jdk_headless.home;
+    # Match upstream Linux wheels, which include the OpenGL ES/EGL GPU path.
+    MEDIAPIPE_DISABLE_GPU = "0";
+
+    bazelFlags = [
+      "--action_env=PYTHON_BIN_PATH=${python.interpreter}"
+      "--copt=-DEGL_NO_X11"
+      "--copt=-DMEDIAPIPE_OMIT_EGL_WINDOW_BIT"
+      "--copt=-DMESA_EGL_NO_X11_HEADERS"
+      "--copt=-DTFLITE_GPU_EXTRA_GLES_DEPS"
+      "--python_path=${python.interpreter}"
+      "--registry=file://${registry}"
+      "--override_repository=llvm-raw=${llvmSrc}"
+      "--repo_env=JAVA_HOME=${jdk_headless.home}"
+      "--repo_env=HERMETIC_PYTHON_VERSION=${hermeticPythonVersion}"
+    ];
+
+    fetchAttrs = {
+      inherit bazelTargets;
+      sha256 = "sha256-RWFY38roh0KRVm0ulCTF+ZT/Y4EHJObucqZS8ju+7Ro=";
+
+      preInstall = ''
+        chmod -R +w "$bazelOut/external"
+        find "$bazelOut/external" -mindepth 1 -maxdepth 1 \
+          -name 'local_*' \
+          ! -name local_config_cuda \
+          ! -name local_config_tensorrt \
+          -exec rm -rf {} +
+        find "$bazelOut/external" -mindepth 1 -maxdepth 1 \
+          -name '@local_*' \
+          ! -name '@local_config_cuda.marker' \
+          ! -name '@local_config_tensorrt.marker' \
+          -exec rm -rf {} +
+        rm -rf \
+          "$bazelOut/external/linux_opencv" \
+          "$bazelOut/external/@linux_opencv.marker" \
+          "$bazelOut"/external/*~local_jdk \
+          "$bazelOut"/external/*~local_jdk.marker \
+          "$bazelOut"/external/*build_bazel_rules_swift_local_config* \
+          "$bazelOut"/external/*local_config_shell* \
+          "$bazelOut"/external/*aspect_tools_telemetry_report*
+        ${nukeReferences}/bin/nuke-refs \
+          "$bazelOut/external/local_config_cuda/crosstool/BUILD"
+      '';
+    };
+
+    buildAttrs = {
+      buildPhase = ''
+        runHook preBuild
+        patch -d "$bazelOut/external/XNNPACK" -p1 < ${./xnnpack-python.patch}
+        substituteInPlace "$bazelOut/external/XNNPACK/BUILD.bazel" \
+          --replace-fail "@python@" "${python.interpreter}"
+        python setup.py bdist_wheel --dist-dir dist
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p "$out"
+        cp dist/*.whl "$out/"
+        runHook postInstall
+      '';
+    };
+  };
+
+  wheelFile = "${bazelBuild}/${pname}-${version}-${pythonTag}-${pythonTag}-${wheelPlatformTag}.whl";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "wheel";
+
+  src = wheelFile;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    libglvnd
+    opencv4
+    stdenv.cc.cc.lib
+  ];
+
+  dependencies = [
+    absl-py
+    certifi
+    flatbuffers
+    matplotlib
+    numpy
+    opencv-contrib-python
+    sounddevice
+  ];
+
+  pythonImportsCheck = [ "mediapipe" ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    ${python.interpreter} - <<'PY'
+    import pathlib
+    import subprocess
+
+    import mediapipe as mp
+    import numpy as np
+
+    data = np.zeros((2, 2, 3), dtype=np.uint8)
+    image = mp.Image(image_format=mp.ImageFormat.SRGB, data=data)
+    assert np.array_equal(data, image.numpy_view())
+
+    library = pathlib.Path(mp.__file__).parent / "tasks/c/libmediapipe.so"
+    needed = set(
+        subprocess.check_output(
+            ["${lib.getExe patchelf}", "--print-needed", library],
+            text=True,
+        ).splitlines()
+    )
+    assert {"libEGL.so.1", "libGLESv2.so.2"} <= needed
+    PY
+    runHook postInstallCheck
+  '';
+
+  MPLCONFIGDIR = "/tmp/matplotlib";
+
+  passthru = {
+    inherit bazelBuild;
+  };
+
+  meta = {
+    description = "On-device machine learning pipelines";
+    homepage = "https://github.com/google-ai-edge/mediapipe";
+    changelog = "https://pypi.org/project/mediapipe/${version}/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Tenshock ];
+    # TODO: enable aarch64-linux after producing its Bazel dependency hash and
+    # validating the locally built wheel on that platform.
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/development/python-modules/mediapipe/nix-build.patch b/pkgs/development/python-modules/mediapipe/nix-build.patch
new file mode 100644
index 000000000000..590d17edb305
--- /dev/null
+++ b/pkgs/development/python-modules/mediapipe/nix-build.patch
@@ -0,0 +1,105 @@
+diff --git a/WORKSPACE b/WORKSPACE
+--- a/WORKSPACE
++++ b/WORKSPACE
+@@ -344,7 +344,10 @@
+ 
+ load("@rules_foreign_cc//foreign_cc:repositories.bzl", "rules_foreign_cc_dependencies")
+ 
+-rules_foreign_cc_dependencies()
++rules_foreign_cc_dependencies(
++    register_built_tools = False,
++    register_default_tools = False,
++)
+ 
+ load("@bazel_features//:deps.bzl", "bazel_features_deps")
+ 
+@@ -479,7 +482,7 @@
+ new_local_repository(
+     name = "linux_opencv",
+     build_file = "@//third_party:opencv_linux.BUILD",
+-    path = "/usr",
++    path = "@opencv4@",
+ )
+ 
+ new_local_repository(
+diff --git a/setup.py b/setup.py
+--- a/setup.py
++++ b/setup.py
+@@ -30,7 +30,7 @@
+ from setuptools.command import build_py
+ from setuptools.command import install
+ 
+-__version__ = 'dev'
++__version__ = '@version@'
+ MP_DISABLE_GPU = os.environ.get('MEDIAPIPE_DISABLE_GPU') != '0'
+ IS_WINDOWS = (platform.system() == 'Windows')
+ IS_MAC = (platform.system() == 'Darwin')
+@@ -231,7 +231,7 @@
+   boolean_options = build_ext.build_ext.boolean_options + ['link-opencv']
+ 
+   def initialize_options(self):
+-    self.link_opencv = False
++    self.link_opencv = True
+     self.skip_build_ext = os.environ.get('SKIP_LIBMEDIAPIPE_BUILD') is not None
+     build_ext.build_ext.initialize_options(self)
+ 
+@@ -259,7 +259,6 @@
+         'build',
+         '--compilation_mode=opt',
+         '--copt=-DNDEBUG',
+-        '--keep_going',
+         str(ext.bazel_target),
+     ] + GPU_OPTIONS
+ 
+@@ -302,7 +301,7 @@
+   boolean_options = build_py.build_py.boolean_options + ['link-opencv']
+ 
+   def initialize_options(self):
+-    self.link_opencv = False
++    self.link_opencv = True
+     build_py.build_py.initialize_options(self)
+ 
+   def finalize_options(self):
+@@ -327,7 +326,7 @@
+   boolean_options = install.install.boolean_options + ['link-opencv']
+ 
+   def initialize_options(self):
+-    self.link_opencv = False
++    self.link_opencv = True
+     install.install.initialize_options(self)
+ 
+   def finalize_options(self):
+diff --git a/third_party/opencv_linux.BUILD b/third_party/opencv_linux.BUILD
+--- a/third_party/opencv_linux.BUILD
++++ b/third_party/opencv_linux.BUILD
+@@ -18,16 +18,17 @@
+         #"include/aarch64-linux-gnu/opencv4/opencv2/cvconfig.h",
+         #"include/arm-linux-gnueabihf/opencv4/opencv2/cvconfig.h",
+         #"include/x86_64-linux-gnu/opencv4/opencv2/cvconfig.h",
+-        #"include/opencv4/opencv2/**/*.h*",
++        "include/opencv4/opencv2/**/*.h*",
+     ]),
+     includes = [
+         # For OpenCV 4.x
+         #"include/aarch64-linux-gnu/opencv4/",
+         #"include/arm-linux-gnueabihf/opencv4/",
+         #"include/x86_64-linux-gnu/opencv4/",
+-        #"include/opencv4/",
++        "include/opencv4/",
+     ],
+     linkopts = [
++        "-L@opencv4@/lib",
+         "-l:libopencv_core.so",
+         "-l:libopencv_calib3d.so",
+         "-l:libopencv_features2d.so",
+diff --git a/third_party/zlib.BUILD b/third_party/zlib.BUILD
+--- a/third_party/zlib.BUILD
++++ b/third_party/zlib.BUILD
+@@ -8,7 +8,6 @@
+     "@platforms//os:windows": [],
+     "//conditions:default": [
+         "-Wno-dangling-else",
+-        "-Wno-format",
+         "-Wno-implicit-function-declaration",
+         "-Wno-incompatible-pointer-types",
+         "-Wno-incompatible-pointer-types-discards-qualifiers",
diff --git a/pkgs/development/python-modules/mediapipe/xnnpack-python.patch b/pkgs/development/python-modules/mediapipe/xnnpack-python.patch
new file mode 100644
index 000000000000..05f6afc5e89e
--- /dev/null
+++ b/pkgs/development/python-modules/mediapipe/xnnpack-python.patch
@@ -0,0 +1,14 @@
+diff --git a/BUILD.bazel b/BUILD.bazel
+--- a/BUILD.bazel
++++ b/BUILD.bazel
+@@ -648,8 +648,8 @@ genrule(
+         ":build_identifier_ukernel_srcs",
+     ],
+     outs = ["src/build_identifier.c"],
+-    cmd = "$(location generate_build_identifier_py) --output $@ --input_file_list $(location :build_identifier_ukernel_srcs_list)",
+-    tools = [":generate_build_identifier_py"],
++    cmd = "@python@ $(location scripts/generate-build-identifier.py) --output $@ --input_file_list $(location :build_identifier_ukernel_srcs_list)",
++    tools = ["scripts/generate-build-identifier.py"],
+ )
+ 
+ xnnpack_cc_library(
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1004932c80bc..93dcf5fa5499 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10708,6 +10708,8 @@ self: super: with self; {
 
   mediafile = callPackage ../development/python-modules/mediafile { };
 
+  mediapipe = callPackage ../development/python-modules/mediapipe { };
+
   mediapy = callPackage ../development/python-modules/mediapy { };
 
   mediawiki-langcodes = callPackage ../development/python-modules/mediawiki-langcodes { };
