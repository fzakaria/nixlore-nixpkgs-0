From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycontrol4: 1.5.0 -> 1.6.0
Date: Wed, 04 Feb 2026 00:23:26 +0000
Message-ID: <486769.patch.5fcdc9a9ba5c@nixpkgs.nixlore.dev>
In-Reply-To: <486769@nixpkgs.nixlore.dev>
References: <486769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486769/commits/5fcdc9a9ba5c7921b3d7d032282b10b55cb9e1ba
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lawtancool/pyControl4/releases/tag/v1.6.0
---
 .../pycontrol4/asyncio-timeout.patch          | 150 ------------------
 .../python-modules/pycontrol4/default.nix     |  17 +-
 2 files changed, 6 insertions(+), 161 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pycontrol4/asyncio-timeout.patch

diff --git a/pkgs/development/python-modules/pycontrol4/asyncio-timeout.patch b/pkgs/development/python-modules/pycontrol4/asyncio-timeout.patch
deleted file mode 100644
index c622815a8cca..000000000000
--- a/pkgs/development/python-modules/pycontrol4/asyncio-timeout.patch
+++ /dev/null
@@ -1,150 +0,0 @@
-commit d110f0ae9a85f42858140c3cc325e69136f5da2f
-Author: Martin Weinelt <hexa@darmstadt.ccc.de>
-Date:   Mon Nov 10 01:54:08 2025 +0100
-
-    Use native asyncio.timeout from python stdlib
-    
-    This drops the dependency on async_timeout and bumps the required Python
-    version to 3.11, which is when asyncio.timeout was introduced.
-
-diff --git a/pyControl4/account.py b/pyControl4/account.py
-index 658f1b3..60c6cd9 100644
---- a/pyControl4/account.py
-+++ b/pyControl4/account.py
-@@ -3,7 +3,7 @@ controller info, and retrieves a bearer token for connecting to a Control4 Direc
- """
- 
- import aiohttp
--import async_timeout
-+import asyncio
- import json
- import logging
- import datetime
-@@ -64,14 +64,14 @@ class C4Account:
-         }
-         if self.session is None:
-             async with aiohttp.ClientSession() as session:
--                with async_timeout.timeout(10):
-+                async with asyncio.timeout(10):
-                     async with session.post(
-                         AUTHENTICATION_ENDPOINT, json=dataDictionary
-                     ) as resp:
-                         await checkResponseForError(await resp.text())
-                         return await resp.text()
-         else:
--            with async_timeout.timeout(10):
-+            async with asyncio.timeout(10):
-                 async with self.session.post(
-                     AUTHENTICATION_ENDPOINT, json=dataDictionary
-                 ) as resp:
-@@ -94,12 +94,12 @@ class C4Account:
-             raise
-         if self.session is None:
-             async with aiohttp.ClientSession() as session:
--                with async_timeout.timeout(10):
-+                async with asyncio.timeout(10):
-                     async with session.get(uri, headers=headers) as resp:
-                         await checkResponseForError(await resp.text())
-                         return await resp.text()
-         else:
--            with async_timeout.timeout(10):
-+            async with asyncio.timeout(10):
-                 async with self.session.get(uri, headers=headers) as resp:
-                     await checkResponseForError(await resp.text())
-                     return await resp.text()
-@@ -125,7 +125,7 @@ class C4Account:
-         }
-         if self.session is None:
-             async with aiohttp.ClientSession() as session:
--                with async_timeout.timeout(10):
-+                async with asyncio.timeout(10):
-                     async with session.post(
-                         CONTROLLER_AUTHORIZATION_ENDPOINT,
-                         headers=headers,
-@@ -134,7 +134,7 @@ class C4Account:
-                         await checkResponseForError(await resp.text())
-                         return await resp.text()
-         else:
--            with async_timeout.timeout(10):
-+            async with asyncio.timeout(10):
-                 async with self.session.post(
-                     CONTROLLER_AUTHORIZATION_ENDPOINT,
-                     headers=headers,
-diff --git a/pyControl4/director.py b/pyControl4/director.py
-index d2bf551..764959d 100644
---- a/pyControl4/director.py
-+++ b/pyControl4/director.py
-@@ -3,7 +3,7 @@ getting details about items on the Director.
- """
- 
- import aiohttp
--import async_timeout
-+import asyncio
- import json
- 
- from .error_handling import checkResponseForError
-@@ -50,14 +50,14 @@ class C4Director:
-             async with aiohttp.ClientSession(
-                 connector=aiohttp.TCPConnector(verify_ssl=False)
-             ) as session:
--                with async_timeout.timeout(10):
-+                async with asyncio.timeout(10):
-                     async with session.get(
-                         self.base_url + uri, headers=self.headers
-                     ) as resp:
-                         await checkResponseForError(await resp.text())
-                         return await resp.text()
-         else:
--            with async_timeout.timeout(10):
-+            async with asyncio.timeout(10):
-                 async with self.session.get(
-                     self.base_url + uri, headers=self.headers
-                 ) as resp:
-@@ -86,14 +86,14 @@ class C4Director:
-             async with aiohttp.ClientSession(
-                 connector=aiohttp.TCPConnector(verify_ssl=False)
-             ) as session:
--                with async_timeout.timeout(10):
-+                async with asyncio.timeout(10):
-                     async with session.post(
-                         self.base_url + uri, headers=self.headers, json=dataDictionary
-                     ) as resp:
-                         await checkResponseForError(await resp.text())
-                         return await resp.text()
-         else:
--            with async_timeout.timeout(10):
-+            async with asyncio.timeout(10):
-                 async with self.session.post(
-                     self.base_url + uri, headers=self.headers, json=dataDictionary
-                 ) as resp:
-diff --git a/pyControl4/websocket.py b/pyControl4/websocket.py
-index 1ee67f2..e8bb37d 100644
---- a/pyControl4/websocket.py
-+++ b/pyControl4/websocket.py
-@@ -1,7 +1,7 @@
- """Handles Websocket connections to a Control4 Director, allowing for real-time updates using callbacks."""
- 
- import aiohttp
--import async_timeout
-+import asyncio
- import socketio_v4 as socketio
- import logging
- 
-@@ -60,7 +60,7 @@ class _C4DirectorNamespace(socketio.AsyncClientNamespace):
-                 async with aiohttp.ClientSession(
-                     connector=aiohttp.TCPConnector(verify_ssl=False)
-                 ) as session:
--                    with async_timeout.timeout(10):
-+                    async with asyncio.timeout(10):
-                         async with session.get(
-                             self.url + self.uri,
-                             params={"JWT": self.token, "SubscriptionClient": clientId},
-@@ -71,7 +71,7 @@ class _C4DirectorNamespace(socketio.AsyncClientNamespace):
-                             self.subscriptionId = data["subscriptionId"]
-                             await self.emit("startSubscription", self.subscriptionId)
-             else:
--                with async_timeout.timeout(10):
-+                async with asyncio.timeout(10):
-                     async with self.session.get(
-                         self.url + self.uri,
-                         params={"JWT": self.token, "SubscriptionClient": clientId},
diff --git a/pkgs/development/python-modules/pycontrol4/default.nix b/pkgs/development/python-modules/pycontrol4/default.nix
index df87584f4cec..2dbf96470953 100644
--- a/pkgs/development/python-modules/pycontrol4/default.nix
+++ b/pkgs/development/python-modules/pycontrol4/default.nix
@@ -10,9 +10,9 @@
   websocket-client,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pycontrol4";
-  version = "1.5.0";
+  version = "1.6.0";
 
   disabled = pythonOlder "3.11";
 
@@ -21,15 +21,10 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "lawtancool";
     repo = "pyControl4";
-    tag = "v${version}";
-    hash = "sha256-r90v9vy8avvEbNKrzZgYtDS5Z5hV66Fd9fF9XJ4r7B4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8Sd39i/PPphGj3SI20ny5PkUU2D6QKMXn+zsRs9taLw=";
   };
 
-  patches = [
-    # https://github.com/lawtancool/pyControl4/pull/47
-    ./asyncio-timeout.patch
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -50,10 +45,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/lawtancool/pyControl4/releases/tag/v${version}";
+    changelog = "https://github.com/lawtancool/pyControl4/releases/tag/${finalAttrs.src.tag}";
     description = "Python 3 asyncio package for interacting with Control4 systems";
     homepage = "https://github.com/lawtancool/pyControl4";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
