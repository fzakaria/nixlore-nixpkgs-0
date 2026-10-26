From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.motionblindsble: 0.1.3 -> 0.1.4
Date: Mon, 26 Oct 2026 14:00:35 +0000
Message-ID: <579235.patch.76a50ff39af4@nixpkgs.nixlore.dev>
In-Reply-To: <579235@nixpkgs.nixlore.dev>
References: <579235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579235/commits/76a50ff39af4b048722c7b6ce61392e14a978f3f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/LennP/motionblindsble/releases/tag/0.1.4
---
 .../motionblindsble/asyncio-compat.patch      | 28 -------------------
 .../motionblindsble/default.nix               |  9 ++----
 2 files changed, 2 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/motionblindsble/asyncio-compat.patch

diff --git a/pkgs/development/python-modules/motionblindsble/asyncio-compat.patch b/pkgs/development/python-modules/motionblindsble/asyncio-compat.patch
deleted file mode 100644
index 1036817062e6..000000000000
--- a/pkgs/development/python-modules/motionblindsble/asyncio-compat.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/motionblindsble/device.py b/motionblindsble/device.py
-index 9c6ecf9..0d9affc 100644
---- a/motionblindsble/device.py
-+++ b/motionblindsble/device.py
-@@ -11,6 +11,8 @@ from asyncio import (
-     TimerHandle,
-     create_task,
-     get_event_loop,
-+    new_event_loop,
-+    set_event_loop,
-     sleep,
-     wait,
- )
-@@ -248,7 +250,13 @@ class ConnectionQueue:
-             )
-             return device._create_task(target=device.establish_connection())
-         _LOGGER.debug("(%s) Connecting", device.ble_device.address)
--        return get_event_loop().create_task(device.establish_connection())
-+        try:
-+            loop = get_event_loop()
-+        except RuntimeError:
-+            loop = new_event_loop()
-+            set_event_loop(loop)
-+
-+        return loop.create_task(device.establish_connection())
- 
-     async def wait_for_connection(self, device: MotionDevice) -> bool:
-         """Wait for a connection, return True to last caller if connected."""
diff --git a/pkgs/development/python-modules/motionblindsble/default.nix b/pkgs/development/python-modules/motionblindsble/default.nix
index 8b7cf0fa36aa..2d1596a95bcb 100644
--- a/pkgs/development/python-modules/motionblindsble/default.nix
+++ b/pkgs/development/python-modules/motionblindsble/default.nix
@@ -12,21 +12,16 @@
 
 buildPythonPackage rec {
   pname = "motionblindsble";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LennP";
     repo = "motionblindsble";
     tag = version;
-    hash = "sha256-1dA3YTjoAhe+p5vk6Xb42a+rE63m2mn5iHhVV/6tlQ0=";
+    hash = "sha256-UG8+hId743z3UIR6DcWuEgQCbKaY5CD+Bw8mqIeWscY=";
   };
 
-  patches = [
-    # https://github.com/LennP/motionblindsble/pull/3
-    ./asyncio-compat.patch
-  ];
-
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "{{VERSION_PLACEHOLDER}}" "${version}"
