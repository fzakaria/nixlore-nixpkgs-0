From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hickle: fix building
Date: Wed, 08 Jul 2026 18:53:44 +0000
Message-ID: <539689.patch.2142d5eafb3f@nixpkgs.nixlore.dev>
In-Reply-To: <539689@nixpkgs.nixlore.dev>
References: <539689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539689/commits/2142d5eafb3f83fd14a46abe8a7242ac847108a6
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hickle/default.nix         | 22 ++---
 .../hickle/numpy-2.3-ndarray-tostring.patch   | 33 -------
 .../hickle/numpy-2.x-support.patch            | 92 -------------------
 3 files changed, 7 insertions(+), 140 deletions(-)
 delete mode 100644 pkgs/development/python-modules/hickle/numpy-2.3-ndarray-tostring.patch
 delete mode 100644 pkgs/development/python-modules/hickle/numpy-2.x-support.patch

diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
index 356cc169915b..9a8c6412eebe 100644
--- a/pkgs/development/python-modules/hickle/default.nix
+++ b/pkgs/development/python-modules/hickle/default.nix
@@ -1,8 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  fetchpatch,
+  fetchFromGitHub,
   h5py,
   numpy,
   dill,
@@ -16,23 +15,16 @@
 
 buildPythonPackage rec {
   pname = "hickle";
-  version = "5.0.3";
+  version = "5.0.3-unstable-2026-07-25";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-An5RzK0nnRaBI6JEUl5shLrA22RgWzEbC9NJiRvgxT4=";
+  src = fetchFromGitHub {
+    owner = "telegraphic";
+    repo = "hickle";
+    rev = "cd92308f564223be999230aeb708988cfb14c2e7";
+    hash = "sha256-+W2svifU1yY4RfxX8zC+8g0h7pjP2hIP6DW4AJSfrVg=";
   };
 
-  patches = [
-    # fixes support for numpy 2.x, the PR is not yet merged https://github.com/telegraphic/hickle/pull/186
-    # FIXME: Remove this patch when the numpy 2.x support arrives
-    ./numpy-2.x-support.patch
-    # fixes test failing with numpy 2.3 as ndarray.tostring was deleted
-    # FIXME: delete once https://github.com/telegraphic/hickle/pull/187 is merged
-    ./numpy-2.3-ndarray-tostring.patch
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/hickle/numpy-2.3-ndarray-tostring.patch b/pkgs/development/python-modules/hickle/numpy-2.3-ndarray-tostring.patch
deleted file mode 100644
index 4539cbebe032..000000000000
--- a/pkgs/development/python-modules/hickle/numpy-2.3-ndarray-tostring.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 7a0d0e625dd9e92159a145a26dd68ef3b61fde6e Mon Sep 17 00:00:00 2001
-From: Sergey Volkov <taranarmo@gmail.com>
-Date: Sun, 29 Jun 2025 10:54:00 +0200
-Subject: [PATCH] replace `ndarray.tostring` with `ndarray.tobytes`
-
-`ndarray.tostring` is deprecated since numpy 1.19 and removed in numpy 2.3
-https://numpy.org/doc/stable/release/2.3.0-notes.html
----
- hickle/tests/test_06_load_astropy.py | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/hickle/tests/test_06_load_astropy.py b/hickle/tests/test_06_load_astropy.py
-index 628a4b3..b630bfd 100755
---- a/hickle/tests/test_06_load_astropy.py
-+++ b/hickle/tests/test_06_load_astropy.py
-@@ -166,7 +166,7 @@ def test_astropy_time_array(h5_data,compression_kwargs):
-         assert reloaded.format == t1.format
-         assert reloaded.scale == t1.scale
-         for index in range(len(t1)):
--             assert reloaded.value[index].tostring() == t1.value[index].tostring()
-+             assert reloaded.value[index].tobytes() == t1.value[index].tobytes()
-         del h_dataset.attrs['np_dtype']
- 
-         reloaded = load_astropy.load_astropy_time_dataset(h_dataset,b'astropy_time',t1.__class__)
-@@ -174,7 +174,7 @@ def test_astropy_time_array(h5_data,compression_kwargs):
-         assert reloaded.format == t1.format
-         assert reloaded.scale == t1.scale
-         for index in range(len(t1)):
--            assert reloaded.value[index].tostring() == t1.value[index].tostring()
-+            assert reloaded.value[index].tobytes() == t1.value[index].tobytes()
-         loop_counter += 1
- 
- 
diff --git a/pkgs/development/python-modules/hickle/numpy-2.x-support.patch b/pkgs/development/python-modules/hickle/numpy-2.x-support.patch
deleted file mode 100644
index 8e88a67abbf1..000000000000
--- a/pkgs/development/python-modules/hickle/numpy-2.x-support.patch
+++ /dev/null
@@ -1,92 +0,0 @@
-From 246d8e82c805e2e49ea0abd39abc9b2d800bde59 Mon Sep 17 00:00:00 2001
-From: Colin Watson <cjwatson@debian.org>
-Date: Mon, 3 Feb 2025 15:28:10 +0000
-Subject: [PATCH] Support numpy 2.0
-
-See: https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
----
- hickle/legacy_v3/loaders/load_numpy.py | 2 +-
- hickle/loaders/load_builtins.py        | 4 ++--
- hickle/loaders/load_numpy.py           | 2 +-
- hickle/tests/test_02_hickle_lookup.py  | 6 +++---
- 4 files changed, 7 insertions(+), 7 deletions(-)
-
-diff --git a/hickle/legacy_v3/loaders/load_numpy.py b/hickle/legacy_v3/loaders/load_numpy.py
-index 0fd6c0a4..d17044bc 100644
---- a/hickle/legacy_v3/loaders/load_numpy.py
-+++ b/hickle/legacy_v3/loaders/load_numpy.py
-@@ -115,7 +115,7 @@ def load_np_scalar_dataset(h_node):
- 
- def load_ndarray_dataset(h_node):
-     py_type, data = get_type_and_data(h_node)
--    return np.array(data, copy=False)
-+    return np.asarray(data)
- 
- def load_ndarray_masked_dataset(h_node):
-     py_type, data = get_type_and_data(h_node)
-diff --git a/hickle/loaders/load_builtins.py b/hickle/loaders/load_builtins.py
-index 7cfbf281..53b74429 100644
---- a/hickle/loaders/load_builtins.py
-+++ b/hickle/loaders/load_builtins.py
-@@ -170,7 +170,7 @@ def create_listlike_dataset(py_obj, h_group, name,list_len = -1,item_dtype = Non
-         # strings and bytes are stored as array of bytes with strings encoded
-         # using utf8 encoding
-         string_data = bytearray(py_obj,"utf8") if isinstance(py_obj,str) else memoryview(py_obj)
--        string_data = np.array(string_data,copy=False)
-+        string_data = np.asarray(string_data)
-         string_data.dtype = 'S1'
-         dataset = h_group.create_dataset( name, data = string_data,shape = (1,string_data.size), **kwargs)
-         dataset.attrs["str_type"] = py_obj.__class__.__name__.encode("ascii")
-@@ -385,7 +385,7 @@ def load_list_dataset(h_node,base_type,py_obj_type):
-         if h_node.dtype.itemsize > 1 and 'bytes' in h_node.dtype.name:
- 
-             # string dataset 4.0.x style convert it back to python string
--            content = np.array(content, copy=False, dtype=str).tolist()
-+            content = np.asarray(content, dtype=str).tolist()
-         else:
- 
-             # decode bytes representing python string before final conversion
-diff --git a/hickle/loaders/load_numpy.py b/hickle/loaders/load_numpy.py
-index a4c76e91..bff98187 100644
---- a/hickle/loaders/load_numpy.py
-+++ b/hickle/loaders/load_numpy.py
-@@ -232,7 +232,7 @@ def load_ndarray_dataset(h_node,base_type,py_obj_type):
-             # not converted to list of string but saved as ar consequently
-             # itemsize of dtype is > 1
-             string_data = bytes(string_data).decode("utf8")
--        return np.array(string_data,copy=False,dtype=dtype)
-+        return np.asarray(string_data,dtype=dtype)
-     if issubclass(py_obj_type,np.matrix):
-         return py_obj_type(data=h_node[()],dtype=dtype)
-     # TODO how to restore other ndarray derived object_types
-diff --git a/hickle/tests/test_02_hickle_lookup.py b/hickle/tests/test_02_hickle_lookup.py
-index 628a2b12..dd91ffd1 100644
---- a/hickle/tests/test_02_hickle_lookup.py
-+++ b/hickle/tests/test_02_hickle_lookup.py
-@@ -816,7 +816,7 @@ def test_ReferenceManager_get_root(h5_data):
-     content = data_group.create_dataset('mydata',data=12)
-     type_table = root_group.create_group('hickle_types_table')
-     int_pickle_string = bytearray(pickle.dumps(int))
--    int_np_entry = np.array(int_pickle_string,copy=False)
-+    int_np_entry = np.asarray(int_pickle_string)
-     int_np_entry.dtype = 'S1'
-     int_entry = type_table.create_dataset(str(len(type_table)),data = int_np_entry,shape =(1,int_np_entry.size))
-     int_base_type = b'int'
-@@ -878,7 +878,7 @@ def test_ReferenceManager(h5_data):
-     with pytest.raises(lookup.ReferenceError):
-         reference_manager = lookup.ReferenceManager(false_root)
-     int_pickle_string = bytearray(pickle.dumps(int))
--    int_np_entry = np.array(int_pickle_string,copy=False)
-+    int_np_entry = np.asarray(int_pickle_string)
-     int_np_entry.dtype = 'S1'
-     int_entry = type_table.create_dataset(str(len(type_table)),data = int_np_entry,shape =(1,int_np_entry.size))
-     int_base_type = b'int'
-@@ -1052,7 +1052,7 @@ def test_ReferenceManager_store_type(h5_data,compression_kwargs):
- @pytest.mark.no_compression
- def test_ReferenceManager_get_manager(h5_data):
-     h_node = h5_data.create_group('some_list')
--    item_data = np.array(memoryview(b'hallo welt lore grueszet dich ipsum aus der lore von ipsum gelort in ipsum'),copy=False)
-+    item_data = np.asarray(memoryview(b'hallo welt lore grueszet dich ipsum aus der lore von ipsum gelort in ipsum'))
-     item_data.dtype = 'S1'
-     h_item = h_node.create_dataset('0',data=item_data,shape=(1,item_data.size))
-     with lookup.ReferenceManager.create_manager(h5_data) as memo:
