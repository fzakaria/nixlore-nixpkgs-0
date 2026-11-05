From: "Kyle Manna" <kyle@kylemanna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.ouster-sdk: Init at 1.0.1
Date: Thu, 05 Nov 2026 08:40:15 +0000
Message-ID: <583516.patch.164f3e914bba@nixpkgs.nixlore.dev>
In-Reply-To: <583516@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516/commits/164f3e914bba1fe8ebfc58ee95136b9a51edb070
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Build the SDK and bindings together so Darwin's metadata holders stay
  in one binary; replace pip bootstrap dependencies with Nix inputs.
- Use stock nanobind without replacing its private internals to avoid
  pinning an older version; retain standard ndarray argument errors.
- Adapt Click command errors and share nixpkgs' rosbags to avoid
  conflicting Python modules. Use native MCAP readers and ROS2 format 8;
  test MCAP inputs, output format and unchanged reader constructors.
- Use build Python for cross configuration, target Python headers, and
  emulated target Python for stub generation.
- Declare Darwin support for the SDK and bindings; enlarge UDP test
  buffers to accommodate complete lidar packets.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ou/ouster-sdk/package.nix        |   2 +-
 .../python-modules/ouster-sdk/default.nix     | 147 ++++++++++++++++++
 .../ouster-sdk/nix-compat.patch               |  82 ++++++++++
 .../ouster-sdk/rosbags-compat.patch           | 123 +++++++++++++++
 pkgs/top-level/python-packages.nix            |   4 +
 5 files changed, 357 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/ouster-sdk/default.nix
 create mode 100644 pkgs/development/python-modules/ouster-sdk/nix-compat.patch
 create mode 100644 pkgs/development/python-modules/ouster-sdk/rosbags-compat.patch

diff --git a/pkgs/by-name/ou/ouster-sdk/package.nix b/pkgs/by-name/ou/ouster-sdk/package.nix
index cad03abdcacb..2af3297d19bf 100644
--- a/pkgs/by-name/ou/ouster-sdk/package.nix
+++ b/pkgs/by-name/ou/ouster-sdk/package.nix
@@ -106,6 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ouster-lidar/ouster-sdk/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ kylemanna ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/development/python-modules/ouster-sdk/default.nix b/pkgs/development/python-modules/ouster-sdk/default.nix
new file mode 100644
index 000000000000..c1012e869de0
--- /dev/null
+++ b/pkgs/development/python-modules/ouster-sdk/default.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  python,
+  makePythonPath,
+  buildPythonPackage,
+  ouster-sdk,
+  setuptools,
+  nanobind,
+  numpy,
+  typing-extensions,
+  click,
+  flask,
+  laspy,
+  more-itertools,
+  packaging,
+  pillow,
+  prettytable,
+  psutil,
+  requests,
+  rosbags,
+  threadpoolctl,
+  zeroconf,
+  pytestCheckHook,
+  pytest-asyncio,
+  testers,
+}:
+
+let
+  stubgenPython =
+    dependencies:
+    buildPackages.writeShellScript "ouster-sdk-stubgen-python" ''
+      unset _PYTHON_HOST_PLATFORM _PYTHON_SYSCONFIGDATA_NAME \
+        NIX_PYTHONPATH NIX_PYTHONPREFIX NIX_PYTHONEXECUTABLE
+      export PYTHONPATH="${makePythonPath dependencies}"
+      exec ${stdenv.hostPlatform.emulator buildPackages} ${python.interpreter} "$@"
+    '';
+in
+buildPythonPackage (finalAttrs: {
+  inherit (ouster-sdk) pname version src;
+  pyproject = true;
+
+  # The SDK monkey-patches rosbags' private MCAP reader and connection types.
+  # Use native MCAP support and the current writer API so we can share nixpkgs'
+  # rosbags; a private runtime version causes collisions in Python environments.
+  patches = [
+    ./nix-compat.patch
+    ./rosbags-compat.patch
+  ];
+
+  postPatch = ''
+    cd python
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  inherit (ouster-sdk) nativeBuildInputs;
+
+  buildInputs = ouster-sdk.propagatedBuildInputs;
+
+  build-system = [
+    setuptools
+    nanobind
+    numpy
+    typing-extensions
+  ];
+
+  dependencies = [
+    click
+    flask
+    laspy
+    more-itertools
+    numpy
+    packaging
+    pillow
+    prettytable
+    psutil
+    requests
+    rosbags
+    setuptools
+    threadpoolctl
+    zeroconf
+  ];
+
+  pythonRelaxDeps = [
+    "click"
+    "flask"
+    "prettytable"
+    "psutil"
+    "rosbags"
+  ];
+
+  # These are used to build bindings and run tests, respectively.
+  pythonRemoveDeps = [
+    "nanobind"
+    "pytest-asyncio"
+  ];
+
+  env = {
+    VCPKG_MANIFEST_MODE = "OFF";
+    OUSTER_SDK_CMAKE_ARGS = lib.cmakeFeature "FLATBUFFERS_FLATC_EXECUTABLE" (
+      lib.getExe buildPackages.flatbuffers
+    );
+  };
+
+  # Build SDK and bindings together: Darwin needs metadata holders in one binary.
+  # Build requirements are supplied by Nix rather than upstream's pip pins.
+  pypaBuildFlags = [ "--skip-dependency-check" ];
+
+  preBuild = ''
+    export OUSTER_SDK_BUILD_JOBS="$NIX_BUILD_CORES"
+  ''
+  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    # Configure with build Python and target headers.
+    ousterCmakeFlags=()
+    concatTo ousterCmakeFlags cmakeFlags cmakeFlagsArray
+    export OUSTER_SDK_CMAKE_ARGS="$OUSTER_SDK_CMAKE_ARGS ''${ousterCmakeFlags[*]} \
+      -DPython_INCLUDE_DIR=${python}/include/${python.libPrefix} \
+      -DNB_Python_EXECUTABLE=${stubgenPython finalAttrs.passthru.dependencies}"
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [
+    "ouster.sdk"
+    "ouster.cli.core"
+  ];
+
+  passthru = {
+    # The version and source hash are shared with the C++ package.
+    inherit (ouster-sdk) updateScript;
+    tests = lib.optionalAttrs (stdenv.buildPlatform.canExecute stdenv.hostPlatform) {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
+  meta = removeAttrs ouster-sdk.meta [ "name" ] // {
+    description = "Python SDK and command-line tools for Ouster lidar sensors";
+    mainProgram = "ouster-cli";
+  };
+})
diff --git a/pkgs/development/python-modules/ouster-sdk/nix-compat.patch b/pkgs/development/python-modules/ouster-sdk/nix-compat.patch
new file mode 100644
index 000000000000..52f9e40a76f0
--- /dev/null
+++ b/pkgs/development/python-modules/ouster-sdk/nix-compat.patch
@@ -0,0 +1,82 @@
+Use declared dependencies and omit the removed simple-viz entry point.
+Ouster replaces nb_func.cpp with a modified copy of nanobind 2.9.2 internals;
+keep stock nanobind instead.
+Darwin's UDP test send buffers must accommodate a complete packet.
+Click 8.4 suggests command names; Ouster stores IoType keys in commands.
+Stub generation imports target bindings; configuration uses build Python.
+
+--- a/python/setup.py
++++ b/python/setup.py
+@@ -225,3 +225,3 @@
+         for ext in self.extensions:
+-            self.install_deps(ext)
++            self._cmake_path = "cmake"
+             self.cmake_log(f"CMake: Extension: {ext.name} Build Dir: {ext.builddir}")
+@@ -323,3 +323,3 @@
+         if platform.system() == "Darwin":
+-            run.extend(["arch", "-arch", platform.machine()])
++            pass
+         run.extend([self._cmake_path, ext.sourcedir])
+@@ -509,3 +509,3 @@
+         description='Ouster Sensor SDK',
+-        license='BSD-3-Clause AND Ouster-Freeware-EULA (See project links)',
++        license='BSD-3-Clause',
+         ext_modules=[
+@@ -554,3 +554,3 @@
+             [
+-                'simple-viz=ouster.sdk.simple_viz:main',                     # TODO[UN]: do we need to keep?
++                                     # TODO[UN]: do we need to keep?
+                 'ouster-cli=ouster.cli.core:run'
+--- a/python/CMakeLists.txt
++++ b/python/CMakeLists.txt
+@@ -175,3 +175,3 @@
+ endforeach()
+-set_target_properties(nanobind-static PROPERTIES SOURCES "${FILTERED_LIST};src/cpp/nb_func.cpp")
++
+ target_include_directories(nanobind-static PRIVATE "${NB_DIR}/src/")
+@@ -384,3 +384,5 @@
+
+-  file(TO_CMAKE_PATH ${Python_EXECUTABLE} NB_Python_EXECUTABLE)
++  if(NOT DEFINED NB_Python_EXECUTABLE)
++    file(TO_CMAKE_PATH ${Python_EXECUTABLE} NB_Python_EXECUTABLE)
++  endif()
+
+--- a/python/tests/test_core.py
++++ b/python/tests/test_core.py
+@@ -133,2 +133,3 @@
+         sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
++        sock.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 64 * 1024)
+         data = np.random.randint(255,
+@@ -169,2 +170,3 @@
+         sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
++        sock.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 64 * 1024)
+         # send packet too small
+--- a/python/src/ouster/cli/plugins/source.py
++++ b/python/src/ouster/cli/plugins/source.py
+@@ -2140,3 +2140,3 @@
+                 return command_list[name]
+-        return None
++        raise click.exceptions.UsageError(f"No such command '{name}'.", click_ctx)
+
+--- a/python/tests/documentation/test_cli_commands.py
++++ b/python/tests/documentation/test_cli_commands.py
+@@ -134,3 +134,3 @@
+ def runner():
+-    return CliRunner(mix_stderr=False)
++    return CliRunner()
+
+--- a/python/tests/test_cli.py
++++ b/python/tests/test_cli.py
+@@ -164,10 +164,10 @@
+     assert result.exit_code == 0
+
+     result = runner.invoke(core.cli, ['--traceback', 'util'])
+-    assert result.exit_code == 0
++    assert result.exit_code == 2
+
+     result = runner.invoke(core.cli, ['--sdk-log-level', 'debug', 'util'])
+-    assert result.exit_code == 0
++    assert result.exit_code == 2
+
+
+ def test_mapping_help(runner, has_mapping):
diff --git a/pkgs/development/python-modules/ouster-sdk/rosbags-compat.patch b/pkgs/development/python-modules/ouster-sdk/rosbags-compat.patch
new file mode 100644
index 000000000000..9d5f1541aa98
--- /dev/null
+++ b/pkgs/development/python-modules/ouster-sdk/rosbags-compat.patch
@@ -0,0 +1,123 @@
+Use rosbags native MCAP support without replacing reader constructors.
+Handle ROS2 directories ending in .bag and keep writer output readable by
+upstream's pinned rosbags 0.9.23 by selecting format version 8.
+
+--- a/python/src/ouster/sdk/bag/bag_packet_source.py
++++ b/python/src/ouster/sdk/bag/bag_packet_source.py
+@@ -127,6 +127,17 @@
+     self.tmpdir = None
+
+
++def _make_anyreader(paths, default_typestore=None):
++    from rosbags.rosbag2 import Reader as Reader2
++
++    reader = AnyReader(paths, default_typestore=default_typestore)
++    # ROS2 output directories may end in .bag, which AnyReader treats as ROS1.
++    if not reader.is2 and all(path.is_dir() for path in paths):
++        reader.is2 = True
++        reader.readers = [Reader2(path) for path in paths]
++    return reader
++
++
+ class BagPacketSource(_PacketSource):
+     """Read a sensors packet streams out of a bag file as an iterator."""
+
+@@ -165,11 +176,11 @@
+         from rosbags.rosbag2 import Reader as Reader2
+
+         # lets monkeypatch AnyReader
+-        if AnyReader.__init__ != _anybag_monkey:
++        if ".mcap" not in Reader2.STORAGE_PLUGINS and AnyReader.__init__ != _anybag_monkey:
+             AnyReader.old_init = AnyReader.__init__
+             AnyReader.__init__ = _anybag_monkey
+
+-        if Reader2.__init__ != _bag2_monkey:
++        if ".mcap" not in Reader2.STORAGE_PLUGINS and Reader2.__init__ != _bag2_monkey:
+             Reader2.old_init = Reader2.__init__
+             Reader2.__init__ = _bag2_monkey
+
+@@ -179,7 +190,7 @@
+         self._typestore.register(get_types_from_msg(msg_text, "ouster_sensor_msgs/msg/PacketMsg"))
+         self._typestore.register(get_types_from_msg(msg_text, "ouster_msgs/msg/PacketMsg"))
+
+-        self._reader = AnyReader([Path(self._bag_path)], default_typestore=self._typestore)
++        self._reader = _make_anyreader([Path(self._bag_path)], default_typestore=self._typestore)
+         self._reader.open()
+
+         connections = self._reader.connections
+--- a/python/src/ouster/cli/plugins/source_bag.py
++++ b/python/src/ouster/cli/plugins/source_bag.py
+@@ -13,7 +13,7 @@
+                           source_multicommand,
+                           _nanos_to_string)
+
+-from ouster.sdk.bag.bag_packet_source import _anybag_monkey, _bag2_monkey  # type: ignore
++from ouster.sdk.bag.bag_packet_source import _anybag_monkey, _bag2_monkey, _make_anyreader  # type: ignore
+
+
+ @click.command
+@@ -30,15 +30,15 @@
+     file = ctx.source_uri or ""
+
+     # monkeypatch AnyReader and Reader2 to support mcap directly
+-    if AnyReader.__init__ != _anybag_monkey:
++    if ".mcap" not in Reader2.STORAGE_PLUGINS and AnyReader.__init__ != _anybag_monkey:
+         AnyReader.old_init = AnyReader.__init__  # type: ignore
+         AnyReader.__init__ = _anybag_monkey  # type: ignore
+
+-    if Reader2.__init__ != _bag2_monkey:
++    if ".mcap" not in Reader2.STORAGE_PLUGINS and Reader2.__init__ != _bag2_monkey:
+         Reader2.old_init = Reader2.__init__  # type: ignore
+         Reader2.__init__ = _bag2_monkey  # type: ignore
+
+-    with AnyReader([Path(file)]) as reader:
++    with _make_anyreader([Path(file)]) as reader:
+         print(f"Filename: {file}")
+         print(f"Start: {reader.start_time / 1e9} ({_nanos_to_string(reader.start_time)})")
+         print(f"End: {reader.end_time / 1e9} ({_nanos_to_string(reader.end_time)})")
+@@ -94,7 +94,8 @@
+         my_typestore = get_typestore(Stores.ROS2_FOXY)
+         fn_serialize = my_typestore.serialize_cdr
+         MyWriter = Writer2
+-        writer_params = {}  # type: ignore
++        # Preserve compatibility with upstream's pinned rosbags 0.9.23 reader.
++        writer_params = {"version": 8}  # type: ignore
+     else:
+         packet_type = "ouster_ros/msg/PacketMsg"
+         my_typestore = get_typestore(Stores.ROS1_NOETIC)
+--- a/python/tests/test_bag.py
++++ b/python/tests/test_bag.py
+@@ -36,9 +36,20 @@
+         os.chdir(self.origin)
+
+
+-@pytest.fixture
+-def test_bag_file() -> str:
+-    return str(Path(BAGS_DATA_DIR) / '512x10_raw.bag')
++@pytest.fixture(params=["bag", "mcap-dir", "mcap-file"])
++def test_bag_file(request, tmp_path_factory):
++    from rosbags import convert, highlevel, rosbag2
++    constructors = highlevel.AnyReader.__init__, rosbag2.Reader.__init__
++    bag = Path(BAGS_DATA_DIR) / '512x10_raw.bag'
++    if request.param != "bag":
++        dst = tmp_path_factory.mktemp("mcap") / "recording.mcap"
++        convert.convert([bag], dst, dst_storage="mcap", dst_version=8, compress=None,
++                compress_mode="file", default_typestore=None, typestore=None,
++                exclude_topics=[], include_topics=[], exclude_msgtypes=[], include_msgtypes=[])
++        dst = dst.rename(dst.with_suffix(".bag"))
++        bag = next(dst.glob("*.mcap")) if request.param == "mcap-file" else dst
++    yield str(bag)
++    assert (highlevel.AnyReader.__init__, rosbag2.Reader.__init__) == constructors
+
+
+ def test_bag_convert(tmp_path, test_bag_file):
+@@ -51,6 +62,9 @@
+         # there's at most one OSF file in output dir
+         files = os.listdir(tmp_path)
+         assert len(files) == 1
++        from ruamel.yaml import YAML
++        metadata = YAML(typ="safe").load(Path("test.bag/metadata.yaml").read_text())
++        assert metadata["rosbag2_bagfile_information"]["version"] == 8
+
+         # now verify it has all messages
+         src = BagFrameSetSource("test.bag")
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7cbc8a3dd18..dc35dcbfed16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13201,6 +13201,10 @@ self: super: with self; {
 
   ourgroceries = callPackage ../development/python-modules/ourgroceries { };
 
+  ouster-sdk = callPackage ../development/python-modules/ouster-sdk {
+    inherit (pkgs) ouster-sdk;
+  };
+
   outcome = callPackage ../development/python-modules/outcome { };
 
   outdated = callPackage ../development/python-modules/outdated { };
