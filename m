From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.sanic: fix aioquic 1.7 compat
Date: Sat, 21 Nov 2026 22:07:56 +0000
Message-ID: <591501.patch.cd09f59a142d@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/cd09f59a142d1c7aef152324196ec2d0de4bd933
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sanic/aioquic-1.7-compat.patch   | 13 +++++++++++++
 pkgs/development/python-modules/sanic/default.nix   | 10 ++++++++--
 2 files changed, 21 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/sanic/aioquic-1.7-compat.patch

diff --git a/pkgs/development/python-modules/sanic/aioquic-1.7-compat.patch b/pkgs/development/python-modules/sanic/aioquic-1.7-compat.patch
new file mode 100644
index 000000000000..108e6aef94e6
--- /dev/null
+++ b/pkgs/development/python-modules/sanic/aioquic-1.7-compat.patch
@@ -0,0 +1,13 @@
+diff --git a/tests/http3/test_http_receiver.py b/tests/http3/test_http_receiver.py
+index 9641791b..64032041 100644
+--- a/tests/http3/test_http_receiver.py
++++ b/tests/http3/test_http_receiver.py
+@@ -48,7 +48,7 @@ def generate_protocol(app):
+     connection._ack_delay = 0
+     connection._loss = Mock()
+     connection._loss.spaces = []
+-    connection._loss.get_loss_detection_time = lambda: None
++    connection._loss.get_loss_detection_time = lambda amplification_limited=False: None
+     connection.datagrams_to_send = Mock(return_value=[])  # type: ignore
+     return Http3Protocol(
+         connection,
diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 1c8591243d9a..d24618f9e807 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -36,8 +36,12 @@ buildPythonPackage rec {
     hash = "sha256-0P5UyLi9W5maoR1EpRxfhysckDWpjgmqndgxsVHm47c=";
   };
 
-  # test compat for testing with pytest-asyncio
-  patches = [ ./pytest9-compat.patch ];
+  patches = [
+    # test compat for testing with pytest-asyncio
+    ./pytest9-compat.patch
+    # api compat with aioquic 1.7
+    ./aioquic-1.7-compat.patch
+  ];
 
   build-system = [ setuptools ];
 
@@ -54,6 +58,8 @@ buildPythonPackage rec {
     websockets
   ];
 
+  pythonRelaxDeps = [ "multidict" ];
+
   optional-dependencies = {
     ext = [ sanic-ext ];
     http3 = [ aioquic ];
