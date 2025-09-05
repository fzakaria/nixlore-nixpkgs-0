From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] rcu: 4.0.24 -> 4.0.25
Date: Fri, 05 Sep 2025 23:22:30 +0000
Message-ID: <440540.patch.a54f59786b88@nixpkgs.nixlore.dev>
In-Reply-To: <440540@nixpkgs.nixlore.dev>
References: <440540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440540/commits/a54f59786b88a8ec64cc81b9c9aecda6bb6d74d5
X-GitHub-Login: Nuxssss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e419db9fc248d8aee6d97cb360ff5e77321c45d9)
---
 .../by-name/rc/rcu/Port-to-paramiko-3.x.patch | 104 -------------
 .../by-name/rc/rcu/Port-to-paramiko-4.x.patch | 140 ++++++++++++++++++
 pkgs/by-name/rc/rcu/package.nix               |   6 +-
 3 files changed, 143 insertions(+), 107 deletions(-)
 delete mode 100644 pkgs/by-name/rc/rcu/Port-to-paramiko-3.x.patch
 create mode 100644 pkgs/by-name/rc/rcu/Port-to-paramiko-4.x.patch

diff --git a/pkgs/by-name/rc/rcu/Port-to-paramiko-3.x.patch b/pkgs/by-name/rc/rcu/Port-to-paramiko-3.x.patch
deleted file mode 100644
index 760d23cea18d..000000000000
--- a/pkgs/by-name/rc/rcu/Port-to-paramiko-3.x.patch
+++ /dev/null
@@ -1,104 +0,0 @@
-From aad61b320d65953fddec10b019a186fc67f57a5d Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Sat, 10 Feb 2024 12:20:29 +0100
-Subject: [PATCH] src/model/transport.py: Port to paramiko 3.x
-
----
- src/model/transport.py | 19 +++++++++----------
- 1 file changed, 9 insertions(+), 10 deletions(-)
-
-diff --git a/src/model/transport.py b/src/model/transport.py
-index 0c2ee16..5a2bd22 100644
---- a/src/model/transport.py
-+++ b/src/model/transport.py
-@@ -117,7 +117,6 @@ from paramiko.kex_gss import KexGSSGex, KexGSSGroup1, KexGSSGroup14
- from paramiko.message import Message
- from paramiko.packet import Packetizer, NeedRekeyException
- from paramiko.primes import ModulusPack
--from paramiko.py3compat import string_types, long, byte_ord, b, input, PY2
- from paramiko.rsakey import RSAKey
- from paramiko.ecdsakey import ECDSAKey
- from paramiko.server import ServerInterface
-@@ -128,7 +127,7 @@ from paramiko.ssh_exception import (
-     ChannelException,
-     ProxyCommandFailure,
- )
--from paramiko.util import retry_on_signal, ClosingContextManager, clamp_value
-+from paramiko.util import ClosingContextManager, clamp_value
- 
- 
- # for thread cleanup
-@@ -396,7 +395,7 @@ class Transport(threading.Thread, ClosingContextManager):
-         self.active = False
-         self.hostname = None
- 
--        if isinstance(sock, string_types):
-+        if isinstance(sock, str):
-             # convert "host:port" into (host, port)
-             hl = sock.split(":", 1)
-             self.hostname = hl[0]
-@@ -419,7 +418,7 @@ class Transport(threading.Thread, ClosingContextManager):
-                     sock = socket.socket(af, socket.SOCK_STREAM)
-                     sock.settimeout(1)
-                     try:
--                        retry_on_signal(lambda: sock.connect((hostname, port)))
-+                        sock.connect((hostname, port))
-                     except socket.error as e:
-                         reason = str(e)
-                     else:
-@@ -542,7 +541,7 @@ class Transport(threading.Thread, ClosingContextManager):
-         """
-         Returns a string representation of this object, for debugging.
-         """
--        id_ = hex(long(id(self)) & xffffffff)
-+        id_ = hex(int(id(self)) & xffffffff)
-         out = "<paramiko.Transport at {}".format(id_)
-         if not self.active:
-             out += " (unconnected)"
-@@ -1123,7 +1122,7 @@ class Transport(threading.Thread, ClosingContextManager):
-         m = Message()
-         m.add_byte(cMSG_IGNORE)
-         if byte_count is None:
--            byte_count = (byte_ord(os.urandom(1)) % 32) + 10
-+            byte_count = (os.urandom(1) % 32) + 10
-         m.add_bytes(os.urandom(byte_count))
-         self._send_user_message(m)
- 
-@@ -1802,7 +1801,7 @@ class Transport(threading.Thread, ClosingContextManager):
-     def stop_thread(self):
-         self.active = False
-         self.packetizer.close()
--        if PY2:
-+        if False:
-             # Original join logic; #520 doesn't appear commonly present under
-             # Python 2.
-             while self.is_alive() and self is not threading.current_thread():
-@@ -1909,7 +1908,7 @@ class Transport(threading.Thread, ClosingContextManager):
-         m = Message()
-         m.add_mpint(self.K)
-         m.add_bytes(self.H)
--        m.add_byte(b(id))
-+        m.add_byte(id.encode("utf8"))
-         m.add_bytes(self.session_id)
-         # Fallback to SHA1 for kex engines that fail to specify a hex
-         # algorithm, or for e.g. transport tests that don't run kexinit.
-@@ -2037,14 +2036,14 @@ class Transport(threading.Thread, ClosingContextManager):
- 
-         # active=True occurs before the thread is launched, to avoid a race
-         _active_threads.append(self)
--        tid = hex(long(id(self)) & xffffffff)
-+        tid = hex(int(id(self)) & xffffffff)
-         if self.server_mode:
-             self._log(DEBUG, "starting thread (server mode): {}".format(tid))
-         else:
-             self._log(DEBUG, "starting thread (client mode): {}".format(tid))
-         try:
-             try:
--                self.packetizer.write_all(b(self.local_version + "\r\n"))
-+                self.packetizer.write_all((self.local_version + "\r\n").encode("utf8"))
-                 self._log(
-                     DEBUG,
-                     "Local version/idstring: {}".format(self.local_version),
--- 
-2.42.0
-
diff --git a/pkgs/by-name/rc/rcu/Port-to-paramiko-4.x.patch b/pkgs/by-name/rc/rcu/Port-to-paramiko-4.x.patch
new file mode 100644
index 000000000000..dd8f76c33379
--- /dev/null
+++ b/pkgs/by-name/rc/rcu/Port-to-paramiko-4.x.patch
@@ -0,0 +1,140 @@
+diff '--color=auto' -ruN a/src/model/transport.py b/src/model/transport.py
+--- a/src/model/transport.py	2025-08-27 17:12:23.761436314 +0200
++++ b/src/model/transport.py	2025-08-27 17:17:35.723006746 +0200
+@@ -105,7 +105,6 @@
+     MSG_NAMES,
+ )
+ from paramiko.compress import ZlibCompressor, ZlibDecompressor
+-from paramiko.dsskey import DSSKey
+ from paramiko.ed25519key import Ed25519Key
+ from paramiko.kex_curve25519 import KexCurve25519
+ from paramiko.kex_gex import KexGex, KexGexSHA256
+@@ -117,7 +116,6 @@
+ from paramiko.message import Message
+ from paramiko.packet import Packetizer, NeedRekeyException
+ from paramiko.primes import ModulusPack
+-from paramiko.py3compat import string_types, long, byte_ord, b, input, PY2
+ from paramiko.rsakey import RSAKey
+ from paramiko.ecdsakey import ECDSAKey
+ from paramiko.server import ServerInterface
+@@ -128,7 +126,7 @@
+     ChannelException,
+     ProxyCommandFailure,
+ )
+-from paramiko.util import retry_on_signal, ClosingContextManager, clamp_value
++from paramiko.util import ClosingContextManager, clamp_value
+ 
+ 
+ # for thread cleanup
+@@ -192,7 +190,6 @@
+         "ecdsa-sha2-nistp384",
+         "ecdsa-sha2-nistp521",
+         "ssh-rsa",
+-        "ssh-dss",
+     )
+     _preferred_kex = (
+         "ecdh-sha2-nistp256",
+@@ -273,8 +270,6 @@
+     _key_info = {
+         "ssh-rsa": RSAKey,
+         "ssh-rsa-cert-v01@openssh.com": RSAKey,
+-        "ssh-dss": DSSKey,
+-        "ssh-dss-cert-v01@openssh.com": DSSKey,
+         "ecdsa-sha2-nistp256": ECDSAKey,
+         "ecdsa-sha2-nistp256-cert-v01@openssh.com": ECDSAKey,
+         "ecdsa-sha2-nistp384": ECDSAKey,
+@@ -396,7 +391,7 @@
+         self.active = False
+         self.hostname = None
+ 
+-        if isinstance(sock, string_types):
++        if isinstance(sock, str):
+             # convert "host:port" into (host, port)
+             hl = sock.split(":", 1)
+             self.hostname = hl[0]
+@@ -419,7 +414,7 @@
+                     sock = socket.socket(af, socket.SOCK_STREAM)
+                     sock.settimeout(1)
+                     try:
+-                        retry_on_signal(lambda: sock.connect((hostname, port)))
++                        sock.connect((hostname, port))
+                     except socket.error as e:
+                         reason = str(e)
+                     else:
+@@ -542,7 +537,7 @@
+         """
+         Returns a string representation of this object, for debugging.
+         """
+-        id_ = hex(long(id(self)) & xffffffff)
++        id_ = hex(int(id(self)) & xffffffff)
+         out = "<paramiko.Transport at {}".format(id_)
+         if not self.active:
+             out += " (unconnected)"
+@@ -749,11 +744,11 @@
+         as a server, the host key is used to sign certain packets during the
+         SSH2 negotiation, so that the client can trust that we are who we say
+         we are.  Because this is used for signing, the key must contain private
+-        key info, not just the public half.  Only one key of each type (RSA or
+-        DSS) is kept.
++        key info, not just the public half.  Only one key of each type (i.e.
++        RSA) is kept.
+ 
+         :param .PKey key:
+-            the host key to add, usually an `.RSAKey` or `.DSSKey`.
++            the host key to add, usually an `.RSAKey`.
+         """
+         self.server_key_dict[key.get_name()] = key
+ 
+@@ -763,7 +758,7 @@
+         client, this method will return the negotiated host key.  If only one
+         type of host key was set with `add_server_key`, that's the only key
+         that will ever be returned.  But in cases where you have set more than
+-        one type of host key (for example, an RSA key and a DSS key), the key
++        one type of host key (for example, an RSA key and another key), the key
+         type will be negotiated by the client, and this method will return the
+         key of the type agreed on.  If the host key has not been negotiated
+         yet, ``None`` is returned.  In client mode, the behavior is undefined.
+@@ -1123,7 +1118,7 @@
+         m = Message()
+         m.add_byte(cMSG_IGNORE)
+         if byte_count is None:
+-            byte_count = (byte_ord(os.urandom(1)) % 32) + 10
++            byte_count = (os.urandom(1) % 32) + 10
+         m.add_bytes(os.urandom(byte_count))
+         self._send_user_message(m)
+ 
+@@ -1802,7 +1797,7 @@
+     def stop_thread(self):
+         self.active = False
+         self.packetizer.close()
+-        if PY2:
++        if False:
+             # Original join logic; #520 doesn't appear commonly present under
+             # Python 2.
+             while self.is_alive() and self is not threading.current_thread():
+@@ -1909,7 +1904,7 @@
+         m = Message()
+         m.add_mpint(self.K)
+         m.add_bytes(self.H)
+-        m.add_byte(b(id))
++        m.add_byte(id.encode("utf8"))
+         m.add_bytes(self.session_id)
+         # Fallback to SHA1 for kex engines that fail to specify a hex
+         # algorithm, or for e.g. transport tests that don't run kexinit.
+@@ -2037,14 +2032,14 @@
+ 
+         # active=True occurs before the thread is launched, to avoid a race
+         _active_threads.append(self)
+-        tid = hex(long(id(self)) & xffffffff)
++        tid = hex(int(id(self)) & xffffffff)
+         if self.server_mode:
+             self._log(DEBUG, "starting thread (server mode): {}".format(tid))
+         else:
+             self._log(DEBUG, "starting thread (client mode): {}".format(tid))
+         try:
+             try:
+-                self.packetizer.write_all(b(self.local_version + "\r\n"))
++                self.packetizer.write_all((self.local_version + "\r\n").encode("utf8"))
+                 self._log(
+                     DEBUG,
+                     "Local version/idstring: {}".format(self.local_version),
diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index bfb401a83b76..9c17d224937c 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -20,7 +20,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "rcu";
-  version = "4.0.24";
+  version = "4.0.25";
 
   format = "other";
 
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication rec {
     let
       src-tarball = requireFile {
         name = "rcu-${version}-source.tar.gz";
-        hash = "sha256-3rZiqg8Uuta3kI2m+2rBZ1XzN9bFds+emhivH5X7sJg=";
+        hash = "sha256-8xcYAQxUmY8beUrRYmOn5UeWibr0EUZLOG4pFfeeSdw=";
         url = "https://www.davisr.me/projects/rcu/";
       };
     in
@@ -39,7 +39,7 @@ python3Packages.buildPythonApplication rec {
     '';
 
   patches = [
-    ./Port-to-paramiko-3.x.patch
+    ./Port-to-paramiko-4.x.patch
   ];
 
   postPatch = ''
