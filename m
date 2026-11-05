From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] galene-stream: fix asyncio runtime error; enable tests
Date: Thu, 05 Nov 2026 18:11:04 +0000
Message-ID: <583711.patch.e4786f34176b@nixpkgs.nixlore.dev>
In-Reply-To: <583711@nixpkgs.nixlore.dev>
References: <583711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583711/commits/e4786f34176b637b26e735411fc54f690a83e171
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit be2ca2dfc632898461ff28137843421a9eb625de)
---
 .../create-and-set-current-event-loop.patch   | 33 +++++++++++++++++++
 pkgs/by-name/ga/galene-stream/package.nix     | 30 ++++++++++++++---
 2 files changed, 59 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ga/galene-stream/create-and-set-current-event-loop.patch

diff --git a/pkgs/by-name/ga/galene-stream/create-and-set-current-event-loop.patch b/pkgs/by-name/ga/galene-stream/create-and-set-current-event-loop.patch
new file mode 100644
index 000000000000..d6143d967b0b
--- /dev/null
+++ b/pkgs/by-name/ga/galene-stream/create-and-set-current-event-loop.patch
@@ -0,0 +1,33 @@
+---
+ galene_stream/cli.py | 3 ++-
+ tests/test_webrtc.py | 3 ++-
+ 2 files changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/galene_stream/cli.py b/galene_stream/cli.py
+index 29480ea..f8a2d61 100644
+--- a/galene_stream/cli.py
++++ b/galene_stream/cli.py
+@@ -29,7 +29,8 @@ def start(opt: argparse.Namespace):
+     )
+ 
+     # Connect and run main even loop
+-    event_loop = asyncio.get_event_loop()
++    event_loop = asyncio.new_event_loop()
++    asyncio.set_event_loop(event_loop)
+     event_loop.run_until_complete(client.connect())
+     try:
+         event_loop.run_until_complete(client.loop(event_loop))
+diff --git a/tests/test_webrtc.py b/tests/test_webrtc.py
+index c1ac879..6489aea 100644
+--- a/tests/test_webrtc.py
++++ b/tests/test_webrtc.py
+@@ -12,7 +12,8 @@ from galene_stream.webrtc import WebRTCClient
+ 
+ def test_init_webrtc():
+     """Test WebRTC initialization."""
+-    event_loop = asyncio.get_event_loop()
++    event_loop = asyncio.new_event_loop()
++    asyncio.set_event_loop(event_loop)
+     client = WebRTCClient("rtmp://localhost:1935/live/test", 1048576, None, None)
+     client.start_pipeline(event_loop, [])
+     client.close_pipeline()
diff --git a/pkgs/by-name/ga/galene-stream/package.nix b/pkgs/by-name/ga/galene-stream/package.nix
index 245b87ff310b..8724fb177ae0 100644
--- a/pkgs/by-name/ga/galene-stream/package.nix
+++ b/pkgs/by-name/ga/galene-stream/package.nix
@@ -23,12 +23,30 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-3TdU3vBVuFle+jon2oJLa/rTLIiwYkvzscTDbMEXD1Q=";
   };
 
-  # When insecure is enabled on both galene and galene-stream, passing the ssl_context with certificate checking disabled when trying to open a websocket connection to ws:// errors out, because no ssl_context is expected to be passed for an SSL-less websocket like that
-  # When --insecure in galene-stream, don't pass ssl_context here
-  # TODO: How does this interact with a galene with insecure disabled? Expecting endpoint there to be wss://. Might need more sophisticated patch.
+  patches = [
+    # Python 3.14 no longer creates an implicit event loop and will raise a
+    # RuntimeError if there is no current one [1^], so we need to do this
+    # ourselves.
+    #
+    # [1^]: https://docs.python.org/3/library/asyncio-eventloop.html#asyncio.get_event_loop
+    ./create-and-set-current-event-loop.patch
+  ];
+
   postPatch = ''
+    # When insecure is enabled on both galene and galene-stream, passing the
+    # ssl_context with certificate checking disabled when trying to open a
+    # websocket connection to ws:// errors out, because no ssl_context is
+    # expected to be passed for an SSL-less websocket like that.
+    #
+    # When --insecure in galene-stream, don't pass ssl_context here.
+    #
+    # TODO: How does this interact with a galene with insecure disabled?
+    # Expecting endpoint there to be wss://. Might need more sophisticated
+    # patch.
     substituteInPlace galene_stream/galene.py \
-      --replace-fail 'await websockets.connect(status["endpoint"], ssl=ssl_context)' 'await websockets.connect(status["endpoint"], ssl=None if self.insecure else ssl_context)'
+      --replace-fail \
+        'await websockets.connect(status["endpoint"], ssl=ssl_context)' \
+        'await websockets.connect(status["endpoint"], ssl=None if self.insecure else ssl_context)'
   '';
 
   strictDeps = true;
@@ -64,6 +82,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
   passthru = {
     tests.vm = nixosTests.galene.stream;
     updateScript = gitUpdater { };
