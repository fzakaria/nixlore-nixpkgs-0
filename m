From: "Kyle Manna" <kyle@kylemanna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.ouster-sdk: Split the rosbags compatibility patch
Date: Sun, 22 Nov 2026 08:47:27 +0000
Message-ID: <591646.patch.637f6cafe281@nixpkgs.nixlore.dev>
In-Reply-To: <591646@nixpkgs.nixlore.dev>
References: <591646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591646/commits/637f6cafe2818f99c79dc0582924c9a5b0be7a4e
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Group the existing reader selection, MCAP constructor guards and ROS2
  metadata version fixes with their corresponding test changes.
- Document each workaround and preserve the patched 1.0.1 sources and
  tests byte for byte so version updates can be reviewed separately.

Assisted-by: Codex (GPT-6)
---
 .../python-modules/ouster-sdk/default.nix     |   4 +-
 .../ouster-sdk/rosbags-compat.patch           | 123 ------------------
 .../ouster-sdk/rosbags-native-mcap.patch      |  66 ++++++++++
 .../ouster-sdk/rosbags-ros2-directories.patch |  86 ++++++++++++
 .../ouster-sdk/rosbags-write-version-8.patch  |  36 +++++
 5 files changed, 191 insertions(+), 124 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ouster-sdk/rosbags-compat.patch
 create mode 100644 pkgs/development/python-modules/ouster-sdk/rosbags-native-mcap.patch
 create mode 100644 pkgs/development/python-modules/ouster-sdk/rosbags-ros2-directories.patch
 create mode 100644 pkgs/development/python-modules/ouster-sdk/rosbags-write-version-8.patch

diff --git a/pkgs/development/python-modules/ouster-sdk/default.nix b/pkgs/development/python-modules/ouster-sdk/default.nix
index e225997a9bda..5f13b4fc590e 100644
--- a/pkgs/development/python-modules/ouster-sdk/default.nix
+++ b/pkgs/development/python-modules/ouster-sdk/default.nix
@@ -46,7 +46,9 @@ buildPythonPackage (finalAttrs: {
   # rosbags; a private runtime version causes collisions in Python environments.
   patches = [
     ./nix-compat.patch
-    ./rosbags-compat.patch
+    ./rosbags-ros2-directories.patch
+    ./rosbags-native-mcap.patch
+    ./rosbags-write-version-8.patch
     ./deterministic-bag-splits.patch
   ];
 
diff --git a/pkgs/development/python-modules/ouster-sdk/rosbags-compat.patch b/pkgs/development/python-modules/ouster-sdk/rosbags-compat.patch
deleted file mode 100644
index 9d5f1541aa98..000000000000
--- a/pkgs/development/python-modules/ouster-sdk/rosbags-compat.patch
+++ /dev/null
@@ -1,123 +0,0 @@
-Use rosbags native MCAP support without replacing reader constructors.
-Handle ROS2 directories ending in .bag and keep writer output readable by
-upstream's pinned rosbags 0.9.23 by selecting format version 8.
-
---- a/python/src/ouster/sdk/bag/bag_packet_source.py
-+++ b/python/src/ouster/sdk/bag/bag_packet_source.py
-@@ -127,6 +127,17 @@
-     self.tmpdir = None
-
-
-+def _make_anyreader(paths, default_typestore=None):
-+    from rosbags.rosbag2 import Reader as Reader2
-+
-+    reader = AnyReader(paths, default_typestore=default_typestore)
-+    # ROS2 output directories may end in .bag, which AnyReader treats as ROS1.
-+    if not reader.is2 and all(path.is_dir() for path in paths):
-+        reader.is2 = True
-+        reader.readers = [Reader2(path) for path in paths]
-+    return reader
-+
-+
- class BagPacketSource(_PacketSource):
-     """Read a sensors packet streams out of a bag file as an iterator."""
-
-@@ -165,11 +176,11 @@
-         from rosbags.rosbag2 import Reader as Reader2
-
-         # lets monkeypatch AnyReader
--        if AnyReader.__init__ != _anybag_monkey:
-+        if ".mcap" not in Reader2.STORAGE_PLUGINS and AnyReader.__init__ != _anybag_monkey:
-             AnyReader.old_init = AnyReader.__init__
-             AnyReader.__init__ = _anybag_monkey
-
--        if Reader2.__init__ != _bag2_monkey:
-+        if ".mcap" not in Reader2.STORAGE_PLUGINS and Reader2.__init__ != _bag2_monkey:
-             Reader2.old_init = Reader2.__init__
-             Reader2.__init__ = _bag2_monkey
-
-@@ -179,7 +190,7 @@
-         self._typestore.register(get_types_from_msg(msg_text, "ouster_sensor_msgs/msg/PacketMsg"))
-         self._typestore.register(get_types_from_msg(msg_text, "ouster_msgs/msg/PacketMsg"))
-
--        self._reader = AnyReader([Path(self._bag_path)], default_typestore=self._typestore)
-+        self._reader = _make_anyreader([Path(self._bag_path)], default_typestore=self._typestore)
-         self._reader.open()
-
-         connections = self._reader.connections
---- a/python/src/ouster/cli/plugins/source_bag.py
-+++ b/python/src/ouster/cli/plugins/source_bag.py
-@@ -13,7 +13,7 @@
-                           source_multicommand,
-                           _nanos_to_string)
-
--from ouster.sdk.bag.bag_packet_source import _anybag_monkey, _bag2_monkey  # type: ignore
-+from ouster.sdk.bag.bag_packet_source import _anybag_monkey, _bag2_monkey, _make_anyreader  # type: ignore
-
-
- @click.command
-@@ -30,15 +30,15 @@
-     file = ctx.source_uri or ""
-
-     # monkeypatch AnyReader and Reader2 to support mcap directly
--    if AnyReader.__init__ != _anybag_monkey:
-+    if ".mcap" not in Reader2.STORAGE_PLUGINS and AnyReader.__init__ != _anybag_monkey:
-         AnyReader.old_init = AnyReader.__init__  # type: ignore
-         AnyReader.__init__ = _anybag_monkey  # type: ignore
-
--    if Reader2.__init__ != _bag2_monkey:
-+    if ".mcap" not in Reader2.STORAGE_PLUGINS and Reader2.__init__ != _bag2_monkey:
-         Reader2.old_init = Reader2.__init__  # type: ignore
-         Reader2.__init__ = _bag2_monkey  # type: ignore
-
--    with AnyReader([Path(file)]) as reader:
-+    with _make_anyreader([Path(file)]) as reader:
-         print(f"Filename: {file}")
-         print(f"Start: {reader.start_time / 1e9} ({_nanos_to_string(reader.start_time)})")
-         print(f"End: {reader.end_time / 1e9} ({_nanos_to_string(reader.end_time)})")
-@@ -94,7 +94,8 @@
-         my_typestore = get_typestore(Stores.ROS2_FOXY)
-         fn_serialize = my_typestore.serialize_cdr
-         MyWriter = Writer2
--        writer_params = {}  # type: ignore
-+        # Preserve compatibility with upstream's pinned rosbags 0.9.23 reader.
-+        writer_params = {"version": 8}  # type: ignore
-     else:
-         packet_type = "ouster_ros/msg/PacketMsg"
-         my_typestore = get_typestore(Stores.ROS1_NOETIC)
---- a/python/tests/test_bag.py
-+++ b/python/tests/test_bag.py
-@@ -36,9 +36,20 @@
-         os.chdir(self.origin)
-
-
--@pytest.fixture
--def test_bag_file() -> str:
--    return str(Path(BAGS_DATA_DIR) / '512x10_raw.bag')
-+@pytest.fixture(params=["bag", "mcap-dir", "mcap-file"])
-+def test_bag_file(request, tmp_path_factory):
-+    from rosbags import convert, highlevel, rosbag2
-+    constructors = highlevel.AnyReader.__init__, rosbag2.Reader.__init__
-+    bag = Path(BAGS_DATA_DIR) / '512x10_raw.bag'
-+    if request.param != "bag":
-+        dst = tmp_path_factory.mktemp("mcap") / "recording.mcap"
-+        convert.convert([bag], dst, dst_storage="mcap", dst_version=8, compress=None,
-+                compress_mode="file", default_typestore=None, typestore=None,
-+                exclude_topics=[], include_topics=[], exclude_msgtypes=[], include_msgtypes=[])
-+        dst = dst.rename(dst.with_suffix(".bag"))
-+        bag = next(dst.glob("*.mcap")) if request.param == "mcap-file" else dst
-+    yield str(bag)
-+    assert (highlevel.AnyReader.__init__, rosbag2.Reader.__init__) == constructors
-
-
- def test_bag_convert(tmp_path, test_bag_file):
-@@ -51,6 +62,9 @@
-         # there's at most one OSF file in output dir
-         files = os.listdir(tmp_path)
-         assert len(files) == 1
-+        from ruamel.yaml import YAML
-+        metadata = YAML(typ="safe").load(Path("test.bag/metadata.yaml").read_text())
-+        assert metadata["rosbag2_bagfile_information"]["version"] == 8
-
-         # now verify it has all messages
-         src = BagFrameSetSource("test.bag")
diff --git a/pkgs/development/python-modules/ouster-sdk/rosbags-native-mcap.patch b/pkgs/development/python-modules/ouster-sdk/rosbags-native-mcap.patch
new file mode 100644
index 000000000000..134c10bf2cf0
--- /dev/null
+++ b/pkgs/development/python-modules/ouster-sdk/rosbags-native-mcap.patch
@@ -0,0 +1,66 @@
+Subject: [PATCH] Use the native MCAP reader when rosbags provides it
+
+Ouster replaces two rosbags reader constructors process-wide to add
+MCAP support through private reader and connection APIs. The rosbags
+version in nixpkgs already registers an MCAP storage plugin. Using it
+avoids file collisions in Python environments that would otherwise
+contain both the packaged rosbags and a private runtime copy.
+
+Check the plugin registry before installing either override in the SDK
+or CLI. Have the shared bag fixture verify that both constructors keep
+their original identities.
+
+---
+diff --git a/python/src/ouster/sdk/bag/bag_packet_source.py b/python/src/ouster/sdk/bag/bag_packet_source.py
+--- a/python/src/ouster/sdk/bag/bag_packet_source.py
++++ b/python/src/ouster/sdk/bag/bag_packet_source.py
+@@ -176,11 +176,11 @@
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
+diff --git a/python/src/ouster/cli/plugins/source_bag.py b/python/src/ouster/cli/plugins/source_bag.py
+--- a/python/src/ouster/cli/plugins/source_bag.py
++++ b/python/src/ouster/cli/plugins/source_bag.py
+@@ -30,11 +30,11 @@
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
+diff --git a/python/tests/test_bag.py b/python/tests/test_bag.py
+--- a/python/tests/test_bag.py
++++ b/python/tests/test_bag.py
+@@ -39,6 +39,7 @@
+ @pytest.fixture(params=["bag", "mcap-dir", "mcap-file"])
+ def test_bag_file(request, tmp_path_factory):
+     from rosbags import convert, highlevel, rosbag2
++    constructors = highlevel.AnyReader.__init__, rosbag2.Reader.__init__
+     bag = Path(BAGS_DATA_DIR) / '512x10_raw.bag'
+     if request.param != "bag":
+         dst = tmp_path_factory.mktemp("mcap") / "recording.mcap"
+@@ -48,6 +49,7 @@
+         dst = dst.rename(dst.with_suffix(".bag"))
+         bag = next(dst.glob("*.mcap")) if request.param == "mcap-file" else dst
+     yield str(bag)
++    assert (highlevel.AnyReader.__init__, rosbag2.Reader.__init__) == constructors
+
+
+ def test_bag_convert(tmp_path, test_bag_file):
diff --git a/pkgs/development/python-modules/ouster-sdk/rosbags-ros2-directories.patch b/pkgs/development/python-modules/ouster-sdk/rosbags-ros2-directories.patch
new file mode 100644
index 000000000000..4b8c92f68b79
--- /dev/null
+++ b/pkgs/development/python-modules/ouster-sdk/rosbags-ros2-directories.patch
@@ -0,0 +1,86 @@
+Subject: [PATCH] Open ROS2 directories ending in .bag
+
+Ouster gives ROS2 output directories a .bag suffix. AnyReader uses that
+suffix to select a ROS1 file reader, so reopening the recording fails.
+
+Select the ROS2 reader for directory inputs in both BagPacketSource and
+the CLI info command. Exercise those paths with a ROS2 directory named
+recording.bag, its standalone MCAP file, and the original ROS1 fixture.
+
+---
+diff --git a/python/src/ouster/sdk/bag/bag_packet_source.py b/python/src/ouster/sdk/bag/bag_packet_source.py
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
+@@ -179,7 +190,7 @@
+         self._typestore.register(get_types_from_msg(msg_text, "ouster_sensor_msgs/msg/PacketMsg"))
+         self._typestore.register(get_types_from_msg(msg_text, "ouster_msgs/msg/PacketMsg"))
+
+-        self._reader = AnyReader([Path(self._bag_path)], default_typestore=self._typestore)
++        self._reader = _make_anyreader([Path(self._bag_path)], default_typestore=self._typestore)
+         self._reader.open()
+
+         connections = self._reader.connections
+diff --git a/python/src/ouster/cli/plugins/source_bag.py b/python/src/ouster/cli/plugins/source_bag.py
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
+@@ -38,7 +38,7 @@
+         Reader2.old_init = Reader2.__init__  # type: ignore
+         Reader2.__init__ = _bag2_monkey  # type: ignore
+
+-    with AnyReader([Path(file)]) as reader:
++    with _make_anyreader([Path(file)]) as reader:
+         print(f"Filename: {file}")
+         print(f"Start: {reader.start_time / 1e9} ({_nanos_to_string(reader.start_time)})")
+         print(f"End: {reader.end_time / 1e9} ({_nanos_to_string(reader.end_time)})")
+diff --git a/python/tests/test_bag.py b/python/tests/test_bag.py
+--- a/python/tests/test_bag.py
++++ b/python/tests/test_bag.py
+@@ -36,9 +36,18 @@
+         os.chdir(self.origin)
+
+
+-@pytest.fixture
+-def test_bag_file() -> str:
+-    return str(Path(BAGS_DATA_DIR) / '512x10_raw.bag')
++@pytest.fixture(params=["bag", "mcap-dir", "mcap-file"])
++def test_bag_file(request, tmp_path_factory):
++    from rosbags import convert, highlevel, rosbag2
++    bag = Path(BAGS_DATA_DIR) / '512x10_raw.bag'
++    if request.param != "bag":
++        dst = tmp_path_factory.mktemp("mcap") / "recording.mcap"
++        convert.convert([bag], dst, dst_storage="mcap", dst_version=8, compress=None,
++                compress_mode="file", default_typestore=None, typestore=None,
++                exclude_topics=[], include_topics=[], exclude_msgtypes=[], include_msgtypes=[])
++        dst = dst.rename(dst.with_suffix(".bag"))
++        bag = next(dst.glob("*.mcap")) if request.param == "mcap-file" else dst
++    yield str(bag)
+
+
+ def test_bag_convert(tmp_path, test_bag_file):
diff --git a/pkgs/development/python-modules/ouster-sdk/rosbags-write-version-8.patch b/pkgs/development/python-modules/ouster-sdk/rosbags-write-version-8.patch
new file mode 100644
index 000000000000..cb3ab368d75a
--- /dev/null
+++ b/pkgs/development/python-modules/ouster-sdk/rosbags-write-version-8.patch
@@ -0,0 +1,36 @@
+Subject: [PATCH] Write ROS2 metadata version 8 for older readers
+
+The writer in nixpkgs' shared rosbags requires an explicit format
+version. Ouster pins rosbags 0.9.23, whose reader supports versions
+through 8.
+
+Write version 8 and check metadata.yaml in the existing conversion test.
+Reading the output with a newer reader alone would also accept version 9.
+
+---
+diff --git a/python/src/ouster/cli/plugins/source_bag.py b/python/src/ouster/cli/plugins/source_bag.py
+--- a/python/src/ouster/cli/plugins/source_bag.py
++++ b/python/src/ouster/cli/plugins/source_bag.py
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
+diff --git a/python/tests/test_bag.py b/python/tests/test_bag.py
+--- a/python/tests/test_bag.py
++++ b/python/tests/test_bag.py
+@@ -62,6 +62,9 @@
+         # there's at most one OSF file in output dir
+         files = os.listdir(tmp_path)
+         assert len(files) == 1
++        from ruamel.yaml import YAML
++        metadata = YAML(typ="safe").load(Path("test.bag/metadata.yaml").read_text())
++        assert metadata["rosbag2_bagfile_information"]["version"] == 8
+
+         # now verify it has all messages
+         src = BagFrameSetSource("test.bag")
