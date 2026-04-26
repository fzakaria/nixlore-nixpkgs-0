From: "dz" <dzmitry@lahoda.pro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.xformers: fix torch 2.9 tests
Date: Sun, 26 Apr 2026 16:41:31 +0000
Message-ID: <513735.patch.6348e94298c2@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735/commits/6348e94298c29c942f2fbb5ca8f4bd9b8452d8ff
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xformers/default.nix       |  5 ++++
 .../xformers/guard-fatal-signal-handler.patch | 27 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/xformers/guard-fatal-signal-handler.patch

diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index 323159a80690..fe73037bf4fa 100644
--- a/pkgs/development/python-modules/xformers/default.nix
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -51,6 +51,11 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     hash = "sha256-UqpRHLN0INpW6sA8DbQCSeL8uhS+IoW60UPVUIh1NY0=";
   };
 
+  patches = [
+    # https://github.com/facebookresearch/xformers/issues/1394
+    ./guard-fatal-signal-handler.patch
+  ];
+
   # ModuleNotFoundError: No module named 'xformers.components'
   postPatch = ''
     touch xformers/components/__init__.py
diff --git a/pkgs/development/python-modules/xformers/guard-fatal-signal-handler.patch b/pkgs/development/python-modules/xformers/guard-fatal-signal-handler.patch
new file mode 100644
index 000000000000..552d9034f9b2
--- /dev/null
+++ b/pkgs/development/python-modules/xformers/guard-fatal-signal-handler.patch
@@ -0,0 +1,27 @@
+diff --git a/tests/multiprocessing_utils.py b/tests/multiprocessing_utils.py
+index 7394cf5..c476e1c 100644
+--- a/tests/multiprocessing_utils.py
++++ b/tests/multiprocessing_utils.py
+@@ -8,6 +8,7 @@ import gc
+ import multiprocessing
+ import os
+ import signal
++import sys
+ from tempfile import _TemporaryFileWrapper, NamedTemporaryFile
+ from typing import Dict, List, Tuple
+
+@@ -67,7 +68,13 @@ class SafeMpContext(multiprocessing.context.BaseContext):
+
+
+ def init_process_group(init_method: str, rank: int, world_size: int):
+-    torch._C._set_print_stack_traces_on_fatal_signal(True)
++    if (
++        sys.platform != "win32"
++        and sys.platform != "darwin"
++        and hasattr(torch._C, "_set_print_stack_traces_on_fatal_signal")
++    ):
++        # Windows and macOS do not support these signal handlers.
++        torch._C._set_print_stack_traces_on_fatal_signal(True)
+
+     if torch.cuda.device_count() >= world_size:
+         backend = "nccl"
