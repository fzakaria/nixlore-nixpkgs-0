From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{etcd,etcd3,python-etcd}: drop
Date: Sat, 04 Jul 2026 16:38:30 +0000
Message-ID: <538432.patch.fd6c6a042e9c@nixpkgs.nixlore.dev>
In-Reply-To: <538432@nixpkgs.nixlore.dev>
References: <538432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538432/commits/fd6c6a042e9c933d5d6329da97a2842138d5a67d
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patroni/package.nix           |   4 +-
 .../python-modules/etcd/default.nix           |  42 ----
 .../python-modules/etcd3/default.nix          |  67 ------
 ...ltiprocessing-errors-for-python-3.14.patch | 194 ------------------
 .../python-modules/python-etcd/default.nix    |  80 --------
 .../python-etcd/remove-getheader-usage.patch  | 131 ------------
 pkgs/top-level/python-packages.nix            |   6 -
 7 files changed, 1 insertion(+), 523 deletions(-)
 delete mode 100644 pkgs/development/python-modules/etcd/default.nix
 delete mode 100644 pkgs/development/python-modules/etcd3/default.nix
 delete mode 100644 pkgs/development/python-modules/python-etcd/Fix-multiprocessing-errors-for-python-3.14.patch
 delete mode 100644 pkgs/development/python-modules/python-etcd/default.nix
 delete mode 100644 pkgs/development/python-modules/python-etcd/remove-getheader-usage.patch

diff --git a/pkgs/by-name/pa/patroni/package.nix b/pkgs/by-name/pa/patroni/package.nix
index c2f035bd9674..b7345eb33a74 100644
--- a/pkgs/by-name/pa/patroni/package.nix
+++ b/pkgs/by-name/pa/patroni/package.nix
@@ -12,7 +12,6 @@
 
     # distributed configuration stores
     "consul"
-    "etcd"
     "etcd3"
     "exhibitor"
     "kubernetes"
@@ -55,8 +54,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   optional-dependencies = with python3Packages; {
     aws = [ boto3 ];
     consul = [ consul ];
-    etcd = [ python-etcd ];
-    etcd3 = [ python-etcd ];
+    etcd3 = [ ];
     exhibitor = [ kazoo ];
     jsonlogger = [ python-json-logger ];
     kubernetes = [ ];
diff --git a/pkgs/development/python-modules/etcd/default.nix b/pkgs/development/python-modules/etcd/default.nix
deleted file mode 100644
index 62be3cf63981..000000000000
--- a/pkgs/development/python-modules/etcd/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  simplejson,
-  pytz,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "etcd";
-  version = "2.0.8";
-  format = "setuptools";
-
-  # PyPI package is incomplete
-  src = fetchFromGitHub {
-    owner = "dsoprea";
-    repo = "PythonEtcdClient";
-    rev = version;
-    hash = "sha256-h+jYIRSNdrGkW3tBV1ifIDEXU46EQGyeJoz/Mxym4pI=";
-  };
-
-  postPatch = ''
-    sed -i -e '13,14d;37d' setup.py
-  '';
-
-  propagatedBuildInputs = [
-    simplejson
-    pytz
-    requests
-  ];
-
-  # No proper tests are available
-  doCheck = false;
-
-  meta = {
-    description = "Python etcd client that just works";
-    homepage = "https://github.com/dsoprea/PythonEtcdClient";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/etcd3/default.nix b/pkgs/development/python-modules/etcd3/default.nix
deleted file mode 100644
index b00729197cb4..000000000000
--- a/pkgs/development/python-modules/etcd3/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  etcd,
-  fetchFromGitHub,
-  grpcio,
-  hypothesis,
-  mock,
-  pifpaf,
-  protobuf,
-  pytestCheckHook,
-  six,
-  tenacity,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "etcd3";
-  version = "0.12.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "kragniz";
-    repo = "python-etcd3";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YM72+fkCDYXl6DORJa/O0sqXqHDWQcFLv2ifQ9kEHBo=";
-  };
-
-  build-system = [ setuptools ];
-
-  env = {
-    # make protobuf compatible with old versions
-    # https://developers.google.com/protocol-buffers/docs/news/2022-05-06#python-updates
-    PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
-  };
-
-  dependencies = [
-    grpcio
-    protobuf
-    six
-    tenacity
-  ];
-
-  # various failures and incompatible with newer hypothesis versions
-  doCheck = false;
-
-  nativeCheckInputs = [
-    etcd
-    hypothesis
-    mock
-    pifpaf
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    pifpaf -e PYTHON run etcd --cluster
-  '';
-
-  pythonImportsCheck = [ "etcd3" ];
-
-  meta = {
-    description = "Python client for the etcd API v3";
-    homepage = "https://github.com/kragniz/python-etcd3";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ moraxyc ];
-  };
-})
diff --git a/pkgs/development/python-modules/python-etcd/Fix-multiprocessing-errors-for-python-3.14.patch b/pkgs/development/python-modules/python-etcd/Fix-multiprocessing-errors-for-python-3.14.patch
deleted file mode 100644
index cd8e1e0ab7b0..000000000000
--- a/pkgs/development/python-modules/python-etcd/Fix-multiprocessing-errors-for-python-3.14.patch
+++ /dev/null
@@ -1,194 +0,0 @@
-From 9a903af867a6f1571ed5716a568afcfbc0010552 Mon Sep 17 00:00:00 2001
-From: Tom van Dijk <18gatenmaker6@gmail.com>
-Date: Sun, 22 Mar 2026 17:01:13 +0100
-Subject: [PATCH] Fix multiprocessing errors for python 3.14
-
----
- src/etcd/tests/integration/test_simple.py | 98 +++++++++++------------
- 1 file changed, 49 insertions(+), 49 deletions(-)
-
-diff --git a/src/etcd/tests/integration/test_simple.py b/src/etcd/tests/integration/test_simple.py
-index 54e2a13..a5de541 100644
---- a/src/etcd/tests/integration/test_simple.py
-+++ b/src/etcd/tests/integration/test_simple.py
-@@ -243,6 +243,14 @@ class TestClusterFunctions(EtcdIntegrationTest):
- 
- 
- class TestWatch(EtcdIntegrationTest):
-+    def watch_change_value(key, newValue):
-+        c = etcd.Client(port=6001)
-+        c.set(key, newValue)
-+
-+    def watch_watch_value(key, queue):
-+        c = etcd.Client(port=6001)
-+        queue.put(c.watch(key).value)
-+
-     def test_watch(self):
-         """INTEGRATION: Receive a watch event from other process"""
- 
-@@ -250,23 +258,15 @@ class TestWatch(EtcdIntegrationTest):
- 
-         queue = multiprocessing.Queue()
- 
--        def change_value(key, newValue):
--            c = etcd.Client(port=6001)
--            c.set(key, newValue)
--
--        def watch_value(key, queue):
--            c = etcd.Client(port=6001)
--            queue.put(c.watch(key).value)
--
-         changer = multiprocessing.Process(
--            target=change_value,
-+            target=TestWatch.watch_change_value,
-             args=(
-                 "/test-key",
-                 "new-test-value",
-             ),
-         )
- 
--        watcher = multiprocessing.Process(target=watch_value, args=("/test-key", queue))
-+        watcher = multiprocessing.Process(target=TestWatch.watch_watch_value, args=("/test-key", queue))
- 
-         watcher.start()
-         time.sleep(1)
-@@ -279,6 +279,16 @@ class TestWatch(EtcdIntegrationTest):
- 
-         assert value == "new-test-value"
- 
-+    def watch_indexed_change_value(key, newValue):
-+        c = etcd.Client(port=6001)
-+        c.set(key, newValue)
-+        c.get(key)
-+
-+    def watch_indexed_watch_value(key, index, queue):
-+        c = etcd.Client(port=6001)
-+        for i in range(0, 3):
-+            queue.put(c.watch(key, index=index + i).value)
-+
-     def test_watch_indexed(self):
-         """INTEGRATION: Receive a watch event from other process, indexed"""
- 
-@@ -290,18 +300,8 @@ class TestWatch(EtcdIntegrationTest):
- 
-         queue = multiprocessing.Queue()
- 
--        def change_value(key, newValue):
--            c = etcd.Client(port=6001)
--            c.set(key, newValue)
--            c.get(key)
--
--        def watch_value(key, index, queue):
--            c = etcd.Client(port=6001)
--            for i in range(0, 3):
--                queue.put(c.watch(key, index=index + i).value)
--
-         proc = multiprocessing.Process(
--            target=change_value,
-+            target=TestWatch.watch_indexed_change_value,
-             args=(
-                 "/test-key",
-                 "test-value3",
-@@ -309,7 +309,7 @@ class TestWatch(EtcdIntegrationTest):
-         )
- 
-         watcher = multiprocessing.Process(
--            target=watch_value, args=("/test-key", original_index, queue)
-+            target=TestWatch.watch_indexed_watch_value, args=("/test-key", original_index, queue)
-         )
- 
-         watcher.start()
-@@ -325,6 +325,19 @@ class TestWatch(EtcdIntegrationTest):
-         watcher.join(timeout=5)
-         proc.join(timeout=5)
- 
-+    def watch_generator_change_value(key):
-+        time.sleep(0.5)
-+        c = etcd.Client(port=6001)
-+        for i in range(0, 3):
-+            c.set(key, "test-value%d" % i)
-+            c.get(key)
-+
-+    def watch_generator_watch_value(key, queue):
-+        c = etcd.Client(port=6001)
-+        for i in range(0, 3):
-+            event = next(c.eternal_watch(key)).value
-+            queue.put(event)
-+
-     def test_watch_generator(self):
-         """INTEGRATION: Receive a watch event from other process (gen)"""
- 
-@@ -332,22 +345,9 @@ class TestWatch(EtcdIntegrationTest):
- 
-         queue = multiprocessing.Queue()
- 
--        def change_value(key):
--            time.sleep(0.5)
--            c = etcd.Client(port=6001)
--            for i in range(0, 3):
--                c.set(key, "test-value%d" % i)
--                c.get(key)
-+        changer = multiprocessing.Process(target=TestWatch.watch_generator_change_value, args=("/test-key",))
- 
--        def watch_value(key, queue):
--            c = etcd.Client(port=6001)
--            for i in range(0, 3):
--                event = next(c.eternal_watch(key)).value
--                queue.put(event)
--
--        changer = multiprocessing.Process(target=change_value, args=("/test-key",))
--
--        watcher = multiprocessing.Process(target=watch_value, args=("/test-key", queue))
-+        watcher = multiprocessing.Process(target=TestWatch.watch_generator_watch_value, args=("/test-key", queue))
- 
-         watcher.start()
-         changer.start()
-@@ -361,6 +361,16 @@ class TestWatch(EtcdIntegrationTest):
-         watcher.join(timeout=5)
-         changer.join(timeout=5)
- 
-+    def watch_indexed_generator_change_value(key, newValue):
-+        c = etcd.Client(port=6001)
-+        c.set(key, newValue)
-+
-+    def watch_indexed_generator_watch_value(key, index, queue):
-+        c = etcd.Client(port=6001)
-+        iterevents = c.eternal_watch(key, index=index)
-+        for i in range(0, 3):
-+            queue.put(next(iterevents).value)
-+
-     def test_watch_indexed_generator(self):
-         """INTEGRATION: Receive a watch event from other process, ixd, (2)"""
- 
-@@ -372,18 +382,8 @@ class TestWatch(EtcdIntegrationTest):
- 
-         queue = multiprocessing.Queue()
- 
--        def change_value(key, newValue):
--            c = etcd.Client(port=6001)
--            c.set(key, newValue)
--
--        def watch_value(key, index, queue):
--            c = etcd.Client(port=6001)
--            iterevents = c.eternal_watch(key, index=index)
--            for i in range(0, 3):
--                queue.put(next(iterevents).value)
--
-         proc = multiprocessing.Process(
--            target=change_value,
-+            target=TestWatch.watch_indexed_generator_change_value,
-             args=(
-                 "/test-key",
-                 "test-value3",
-@@ -391,7 +391,7 @@ class TestWatch(EtcdIntegrationTest):
-         )
- 
-         watcher = multiprocessing.Process(
--            target=watch_value, args=("/test-key", original_index, queue)
-+            target=TestWatch.watch_indexed_generator_watch_value, args=("/test-key", original_index, queue)
-         )
- 
-         watcher.start()
--- 
-2.53.0
-
diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
deleted file mode 100644
index 63d7a5c5cff7..000000000000
--- a/pkgs/development/python-modules/python-etcd/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  nix-update-script,
-  fetchFromGitHub,
-  setuptools,
-  urllib3,
-  dnspython,
-  pytestCheckHook,
-  etcd_3_4,
-  mock,
-  pyopenssl,
-  python,
-}:
-
-buildPythonPackage {
-  pname = "python-etcd";
-  version = "0.4.5-unstable-2024-08-09";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jplana";
-    repo = "python-etcd";
-    rev = "d2889f7b23feee8797657b19c404f0d4034dd03c";
-    hash = "sha256-osiSeBdZBT3w9pJUBxD7cI9/2T7eiyj6M6+87T8bTj0=";
-  };
-
-  patches = [
-    ./remove-getheader-usage.patch
-  ]
-  ++ lib.optionals (python.pythonAtLeast "3.14") [
-    ./Fix-multiprocessing-errors-for-python-3.14.patch
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    urllib3
-    dnspython
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    etcd_3_4
-    mock
-    pyopenssl
-  ];
-
-  # arm64 is an unsupported platform on etcd 3.4. should be able to be removed on >= etcd 3.5
-  doCheck = !stdenv.hostPlatform.isAarch64;
-
-  preCheck = ''
-    for file in "test_auth" "integration/test_simple"; do
-      substituteInPlace src/etcd/tests/$file.py \
-        --replace-fail "assertEquals" "assertEqual"
-    done
-  '';
-
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Seems to be failing because of network restrictions
-    # AttributeError: Can't get local object 'TestWatch.test_watch_indexed_generator.<locals>.watch_value'
-    "test_watch"
-    "test_watch_generator"
-    "test_watch_indexed"
-    "test_watch_indexed_generator"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
-
-  meta = {
-    description = "Python client for Etcd";
-    homepage = "https://github.com/jplana/python-etcd";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/development/python-modules/python-etcd/remove-getheader-usage.patch b/pkgs/development/python-modules/python-etcd/remove-getheader-usage.patch
deleted file mode 100644
index 348aecf7b0ba..000000000000
--- a/pkgs/development/python-modules/python-etcd/remove-getheader-usage.patch
+++ /dev/null
@@ -1,131 +0,0 @@
-From 38ba4e559a38279417719440174df6ca2bc203c5 Mon Sep 17 00:00:00 2001
-From: Priyanshu Tripathi <priyanshu.tripathi@deshaw.com>
-Date: Fri, 16 Jan 2026 06:50:43 -0500
-Subject: [PATCH] fix: migrate away from deprecated `HTTPResponse.getheader()`
- method
-
-With urllib3 v2.6.0, `HTTPResponse.getheader()` was removed with the alternative
-being `HTTPResponse.headers`, a dictionary that can be queried with `headers.get()`
-
-See: https://github.com/urllib3/urllib3/pull/3622
----
- src/etcd/__init__.py                    | 2 +-
- src/etcd/client.py                      | 2 +-
- src/etcd/tests/unit/__init__.py         | 2 +-
- src/etcd/tests/unit/test_client.py      | 6 +++---
- src/etcd/tests/unit/test_old_request.py | 6 ------
- src/etcd/tests/unit/test_request.py     | 4 ++--
- 6 files changed, 8 insertions(+), 14 deletions(-)
-
-diff --git a/src/etcd/__init__.py b/src/etcd/__init__.py
-index d716e9b..e85918e 100644
---- a/src/etcd/__init__.py
-+++ b/src/etcd/__init__.py
-@@ -61,7 +61,7 @@ class EtcdResult(object):
-                 self.dir = True
- 
-     def parse_headers(self, response):
--        headers = response.getheaders()
-+        headers = response.headers
-         self.etcd_index = int(headers.get("x-etcd-index", 1))
-         self.raft_index = int(headers.get("x-raft-index", 1))
- 
-diff --git a/src/etcd/client.py b/src/etcd/client.py
-index a011757..5acea07 100644
---- a/src/etcd/client.py
-+++ b/src/etcd/client.py
-@@ -975,7 +975,7 @@ class Client(object):
-         )
- 
-     def _check_cluster_id(self, response, path):
--        cluster_id = response.getheader("x-etcd-cluster-id")
-+        cluster_id = response.headers.get("x-etcd-cluster-id")
-         if not cluster_id:
-             if self.version_prefix in path:
-                 _log.warning("etcd response did not contain a cluster ID")
-diff --git a/src/etcd/tests/unit/__init__.py b/src/etcd/tests/unit/__init__.py
-index a1b95c4..43bc9b5 100644
---- a/src/etcd/tests/unit/__init__.py
-+++ b/src/etcd/tests/unit/__init__.py
-@@ -22,7 +22,7 @@ class TestClientApiBase(unittest.TestCase):
-         r = mock.create_autospec(urllib3.response.HTTPResponse)()
-         r.status = s
-         r.data = data
--        r.getheader.return_value = cluster_id or "abcd1234"
-+        r.headers = {"x-etcd-cluster-id": cluster_id or "abcd1234"}
-         return r
- 
-     def _mock_api(self, status, d, cluster_id=None):
-diff --git a/src/etcd/tests/unit/test_client.py b/src/etcd/tests/unit/test_client.py
-index 37cdee1..64b2650 100644
---- a/src/etcd/tests/unit/test_client.py
-+++ b/src/etcd/tests/unit/test_client.py
-@@ -121,7 +121,7 @@ class TestClient(TestClientApiBase):
-         """Verify _set_version_info makes the proper call to the server"""
-         data = {"etcdserver": "2.2.3", "etcdcluster": "2.3.0"}
-         self._mock_api(200, data)
--        self.client.api_execute.return_value.getheader.return_value = None
-+        self.client.api_execute.return_value.headers = {}
-         # Create the client and make the call.
-         self.client._set_version_info()
- 
-@@ -135,7 +135,7 @@ class TestClient(TestClientApiBase):
-         """Ensure the version property is set on first access."""
-         data = {"etcdserver": "2.2.3", "etcdcluster": "2.3.0"}
-         self._mock_api(200, data)
--        self.client.api_execute.return_value.getheader.return_value = None
-+        self.client.api_execute.return_value.headers = {}
- 
-         # Verify the version property is set
-         self.assertEqual("2.2.3", self.client.version)
-@@ -144,7 +144,7 @@ class TestClient(TestClientApiBase):
-         """Ensure the cluster version property is set on first access."""
-         data = {"etcdserver": "2.2.3", "etcdcluster": "2.3.0"}
-         self._mock_api(200, data)
--        self.client.api_execute.return_value.getheader.return_value = None
-+        self.client.api_execute.return_value.headers = {}
-         # Verify the cluster_version property is set
-         self.assertEqual("2.3.0", self.client.cluster_version)
- 
-diff --git a/src/etcd/tests/unit/test_old_request.py b/src/etcd/tests/unit/test_old_request.py
-index b660c24..f2a0410 100644
---- a/src/etcd/tests/unit/test_old_request.py
-+++ b/src/etcd/tests/unit/test_old_request.py
-@@ -17,12 +17,6 @@ class FakeHTTPResponse(object):
-             "x-etcd-cluster-id": "abdef12345",
-         }
- 
--    def getheaders(self):
--        return self.headers
--
--    def getheader(self, header):
--        return self.headers[header]
--
- 
- class TestClientRequest(unittest.TestCase):
-     def test_set(self):
-diff --git a/src/etcd/tests/unit/test_request.py b/src/etcd/tests/unit/test_request.py
-index 7685dca..1cb7fd1 100644
---- a/src/etcd/tests/unit/test_request.py
-+++ b/src/etcd/tests/unit/test_request.py
-@@ -381,7 +381,7 @@ class TestClientRequest(TestClientApiInterface):
- 
-     def _mock_api(self, status, d, cluster_id=None):
-         resp = self._prepare_response(status, d)
--        resp.getheader.return_value = cluster_id or "abcdef1234"
-+        resp.headers = {"x-etcd-cluster-id": cluster_id or "abcdef1234"}
-         self.client.http.request_encode_body = mock.MagicMock(return_value=resp)
-         self.client.http.request = mock.MagicMock(return_value=resp)
- 
-@@ -389,7 +389,7 @@ class TestClientRequest(TestClientApiInterface):
-         resp = self._prepare_response(
-             500, {"errorCode": error_code, "message": msg, "cause": cause}
-         )
--        resp.getheader.return_value = cluster_id or "abcdef1234"
-+        resp.headers = {"x-etcd-cluster-id": cluster_id or "abcdef1234"}
-         self.client.http.request_encode_body = mock.create_autospec(
-             self.client.http.request_encode_body, return_value=resp
-         )
--- 
-2.51.0
-
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07ba15628bb2..556e5f3bb9fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5286,10 +5286,6 @@ self: super: with self; {
 
   et-xmlfile = callPackage ../development/python-modules/et-xmlfile { };
 
-  etcd = callPackage ../development/python-modules/etcd { };
-
-  etcd3 = callPackage ../development/python-modules/etcd3 { inherit (pkgs) etcd; };
-
   ete3 = callPackage ../development/python-modules/ete3 { };
 
   etebase = callPackage ../development/python-modules/etebase { };
@@ -16156,8 +16152,6 @@ self: super: with self; {
 
   python-escpos = callPackage ../development/python-modules/python-escpos { };
 
-  python-etcd = callPackage ../development/python-modules/python-etcd { };
-
   python-etherscan-api = callPackage ../development/python-modules/python-etherscan-api { };
 
   python-ev3dev2 = callPackage ../development/python-modules/python-ev3dev2 { };
