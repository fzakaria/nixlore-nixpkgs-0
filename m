From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/76] python314Packages.motionblindsble: fix tests
Date: Mon, 30 Mar 2026 05:27:29 +0000
Message-ID: <504899.patch.d22a9e07347a@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/d22a9e07347a349203553151405a8e461d01706d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../motionblindsble/asyncio-compat.patch      | 28 +++++++++++++++++++
 .../motionblindsble/default.nix               |  5 ++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/motionblindsble/asyncio-compat.patch

diff --git a/pkgs/development/python-modules/motionblindsble/asyncio-compat.patch b/pkgs/development/python-modules/motionblindsble/asyncio-compat.patch
new file mode 100644
index 000000000000..1036817062e6
--- /dev/null
+++ b/pkgs/development/python-modules/motionblindsble/asyncio-compat.patch
@@ -0,0 +1,28 @@
+diff --git a/motionblindsble/device.py b/motionblindsble/device.py
+index 9c6ecf9..0d9affc 100644
+--- a/motionblindsble/device.py
++++ b/motionblindsble/device.py
+@@ -11,6 +11,8 @@ from asyncio import (
+     TimerHandle,
+     create_task,
+     get_event_loop,
++    new_event_loop,
++    set_event_loop,
+     sleep,
+     wait,
+ )
+@@ -248,7 +250,13 @@ class ConnectionQueue:
+             )
+             return device._create_task(target=device.establish_connection())
+         _LOGGER.debug("(%s) Connecting", device.ble_device.address)
+-        return get_event_loop().create_task(device.establish_connection())
++        try:
++            loop = get_event_loop()
++        except RuntimeError:
++            loop = new_event_loop()
++            set_event_loop(loop)
++
++        return loop.create_task(device.establish_connection())
+ 
+     async def wait_for_connection(self, device: MotionDevice) -> bool:
+         """Wait for a connection, return True to last caller if connected."""
diff --git a/pkgs/development/python-modules/motionblindsble/default.nix b/pkgs/development/python-modules/motionblindsble/default.nix
index 4a1336dabe68..8b7cf0fa36aa 100644
--- a/pkgs/development/python-modules/motionblindsble/default.nix
+++ b/pkgs/development/python-modules/motionblindsble/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-1dA3YTjoAhe+p5vk6Xb42a+rE63m2mn5iHhVV/6tlQ0=";
   };
 
+  patches = [
+    # https://github.com/LennP/motionblindsble/pull/3
+    ./asyncio-compat.patch
+  ];
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "{{VERSION_PLACEHOLDER}}" "${version}"
