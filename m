From: "Henrique Oliveira" <github@m0streng0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/76] rcu: 5.1.0 -> 5.1.1
Date: Thu, 27 Aug 2026 19:20:40 +0000
Message-ID: <557137.patch.39708d4ad54d@nixpkgs.nixlore.dev>
In-Reply-To: <557137@nixpkgs.nixlore.dev>
References: <557137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557137/commits/39708d4ad54dce99da21ec0c8218e8d1358ffe17
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update patches for compatibility with paramiko 5.0.0 and Python 3.14:
- Port-to-paramiko-5.x.patch: Remove GSSAPI support (ssh_gss, kex_gss),
DSS key support, SHA-1 key exchange algorithms (KexGroup1, KexGroup14,
KexGex), and py3compat references (string_types, long, byte_ord, b,
PY2), all removed upstream in paramiko 4.x and 5.0.
- Fix-urllib-cafile.patch: use ssl.create_default_context() instead of
the removed cafile kwarg in urllib.request.urlopen(), fixing the update
checker on Python 3.12+.
- Fix-Python-SyntaxWarnings.patch: convert regex strings with invalid
escape sequences to raw strings, fixing SyntaxWarnings on Python 3.12+
that will become errors in future versions.
---
 .../rc/rcu/Fix-Python-SyntaxWarnings.patch    | 213 +++++++++
 pkgs/by-name/rc/rcu/Fix-urllib-cafile.patch   |  29 ++
 .../by-name/rc/rcu/Port-to-paramiko-4.x.patch | 140 ------
 .../by-name/rc/rcu/Port-to-paramiko-5.x.patch | 408 ++++++++++++++++++
 pkgs/by-name/rc/rcu/package.nix               |  17 +-
 5 files changed, 664 insertions(+), 143 deletions(-)
 create mode 100644 pkgs/by-name/rc/rcu/Fix-Python-SyntaxWarnings.patch
 create mode 100644 pkgs/by-name/rc/rcu/Fix-urllib-cafile.patch
 delete mode 100644 pkgs/by-name/rc/rcu/Port-to-paramiko-4.x.patch
 create mode 100644 pkgs/by-name/rc/rcu/Port-to-paramiko-5.x.patch

diff --git a/pkgs/by-name/rc/rcu/Fix-Python-SyntaxWarnings.patch b/pkgs/by-name/rc/rcu/Fix-Python-SyntaxWarnings.patch
new file mode 100644
index 000000000000..820b094b913e
--- /dev/null
+++ b/pkgs/by-name/rc/rcu/Fix-Python-SyntaxWarnings.patch
@@ -0,0 +1,213 @@
+diff --git a/src/controllers/UIController.py b/src/controllers/UIController.py
+index ea30505..d4cf90c 100644
+--- a/src/controllers/UIController.py
++++ b/src/controllers/UIController.py
+@@ -39,7 +39,7 @@ class UIController:
+     # Override in the pane class
+     compat_hw = ['RM100', 'RM102', 'RM110', 'RM02A', 'RM03A', 'RM12A']
+     xochitl_versions = [
+-        '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$',
++        r'^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$',
+         '^Parabola.*']
+ 
+     # Set to True to keep enabled for backups
+diff --git a/src/model/document.py b/src/model/document.py
+index 57ea53a..979c72a 100644
+--- a/src/model/document.py
++++ b/src/model/document.py
+@@ -823,7 +823,7 @@ class Document(GenericNotebookType):
+             iface = 'usb0'
+ 
+         # Is the interface active?
+-        cmd = "/sbin/ifconfig {} | grep -q '10\.11\.99\.1'; echo $?".format(iface)
++        cmd = r"/sbin/ifconfig {} | grep -q '10\.11\.99\.1'; echo $?".format(iface)
+         out, err = self.model.run_cmd(cmd)
+         iface_active = False
+         if '0' == out.strip():
+diff --git a/src/model/generic_notebook_type.py b/src/model/generic_notebook_type.py
+index 0c78adf..f4d9d2e 100644
+--- a/src/model/generic_notebook_type.py
++++ b/src/model/generic_notebook_type.py
+@@ -36,7 +36,7 @@ class GenericNotebookType:
+ 
+     @classmethod
+     def get_sanitized_name(cls, name):
+-        sanitized = re.sub('[\/\\\!\@\#\$\%\^\&\*\~\|\:\;\?\`\’\“\'\"]',
++        sanitized = re.sub(r'[\/\\\!\@\#\$\%\^\&\*\~\|\:\;\?\`\’\“\'\"]',
+                            '_',
+                            name)
+         return sanitized
+diff --git a/src/model/rcu.py b/src/model/rcu.py
+index aa3034f..fc5d479 100644
+--- a/src/model/rcu.py
++++ b/src/model/rcu.py
+@@ -309,7 +309,7 @@ class RCU:
+             'FreeBSD': 'cd "{}" && ./imx_usb.fbsd12'.format(recoverydir),
+             'Linux': 'cd "{}" && ./imx_usb.linux'.format(recoverydir),
+             'Darwin': 'cd "{}" && ./imx_usb.mac'.format(recoverydir),
+-            'Windows': 'cd /d "{}" && .\imx_usb.win10'.format(recoverydir)
++            'Windows': r'cd /d "{}" && .\imx_usb.win10'.format(recoverydir)
+         }
+         plat = platform.system()
+ 
+@@ -774,7 +774,7 @@ class RCU:
+         # Find safe templates, disable the rest. Safe ones (as is
+         # currently supported) must exist as either .svg or .png.
+         searchpath = Template.syspathpfx
+-        cmd = 'cd "{}" && ls *.svg *.png | sed "s/\.svg//g" | sed "s/\.png//g"'.format(searchpath)
++        cmd = r'cd "{}" && ls *.svg *.png | sed "s/\.svg//g" | sed "s/\.png//g"'.format(searchpath)
+         out, err = self.run_cmd(cmd)
+         passing_templates = set(out.strip().splitlines())
+ 
+diff --git a/src/model/text_handler.py b/src/model/text_handler.py
+index 75833a8..a6b5b51 100644
+--- a/src/model/text_handler.py
++++ b/src/model/text_handler.py
+@@ -132,26 +132,26 @@ class BlockManager:
+             ('^# ', ParagraphStyle.HEADING),
+             ('^## ', ParagraphStyle.HEADING2),
+             # Asterisk bullets
+-            ('^\* ', ParagraphStyle.BULLET),
+-            ('^  \* ', ParagraphStyle.BULLET2),
+-            ('^\* \[ \] ', ParagraphStyle.CHECKBOX),
+-            ('^\* \[X\] ', ParagraphStyle.CHECKBOX_CHECKED),
+-            ('^\* \[x\] ', ParagraphStyle.CHECKBOX_CHECKED),
+-            ('^  \* \[ \] ', ParagraphStyle.CHECKBOX2),
+-            ('^  \* \[X\] ', ParagraphStyle.CHECKBOX2_CHECKED),
+-            ('^  \* \[x\] ', ParagraphStyle.CHECKBOX2_CHECKED),
++            (r'^\* ', ParagraphStyle.BULLET),
++            (r'^  \* ', ParagraphStyle.BULLET2),
++            (r'^\* \[ \] ', ParagraphStyle.CHECKBOX),
++            (r'^\* \[X\] ', ParagraphStyle.CHECKBOX_CHECKED),
++            (r'^\* \[x\] ', ParagraphStyle.CHECKBOX_CHECKED),
++            (r'^  \* \[ \] ', ParagraphStyle.CHECKBOX2),
++            (r'^  \* \[X\] ', ParagraphStyle.CHECKBOX2_CHECKED),
++            (r'^  \* \[x\] ', ParagraphStyle.CHECKBOX2_CHECKED),
+             # Hyphen bullets
+-            ('^\- ', ParagraphStyle.BULLET),
+-            ('^  \- ', ParagraphStyle.BULLET2),
+-            ('^\- \[ \] ', ParagraphStyle.CHECKBOX),
+-            ('^\- \[X\] ', ParagraphStyle.CHECKBOX_CHECKED),
+-            ('^\- \[x\] ', ParagraphStyle.CHECKBOX_CHECKED),
+-            ('^  \- \[ \] ', ParagraphStyle.CHECKBOX2),
+-            ('^  \- \[X\] ', ParagraphStyle.CHECKBOX2_CHECKED),
+-            ('^  \- \[x\] ', ParagraphStyle.CHECKBOX2_CHECKED),
++            (r'^\- ', ParagraphStyle.BULLET),
++            (r'^  \- ', ParagraphStyle.BULLET2),
++            (r'^\- \[ \] ', ParagraphStyle.CHECKBOX),
++            (r'^\- \[X\] ', ParagraphStyle.CHECKBOX_CHECKED),
++            (r'^\- \[x\] ', ParagraphStyle.CHECKBOX_CHECKED),
++            (r'^  \- \[ \] ', ParagraphStyle.CHECKBOX2),
++            (r'^  \- \[X\] ', ParagraphStyle.CHECKBOX2_CHECKED),
++            (r'^  \- \[x\] ', ParagraphStyle.CHECKBOX2_CHECKED),
+             # Numbers
+-            ('^[0-9]+\. ', ParagraphStyle.NUMBER),
+-            ('^  [0-9]+\. ', ParagraphStyle.NUMBER2)
++            (r'^[0-9]+\. ', ParagraphStyle.NUMBER),
++            (r'^  [0-9]+\. ', ParagraphStyle.NUMBER2)
+         ]
+         for t in style_table:
+             pat = re.compile(t[0])
+@@ -168,7 +168,7 @@ class BlockManager:
+         # Currently, these are 1:1 with Markdown format tags, but
+         # that might not always be the case! (2026-01)
+         # ***value***, **value**, or *value*
+-        pattern = '(\*\*\*.*?\*\*\*|\*\*.*?\*\*|\*.*?\*)'
++        pattern = r'(\*\*\*.*?\*\*\*|\*\*.*?\*\*|\*.*?\*)'
+         ret = re.split(pattern, line)
+         # no empty ones
+         for ri in ret:
+diff --git a/src/panes/notebooks/pane.py b/src/panes/notebooks/pane.py
+index 50d8eaa..6fb137f 100644
+--- a/src/panes/notebooks/pane.py
++++ b/src/panes/notebooks/pane.py
+@@ -82,11 +82,11 @@ class NotebooksPane(UIController):
+     ui_filename = Path(adir / bdir / 'notebooks.ui')
+ 
+     xochitl_versions = [
+-        '^[1-2]\.[0-9]+\.[0-9]+\.[0-9]+$',
+-        '^3\.[0-4]\.[0-9]+\.[0-9]+$',
+-        '^3\.[0-9]\.[0-9]\.[0-9]+$',
+-        '^3\.1[0-9]\.[0-9]\.[0-9]+$',
+-        '^3\.2[0-7]\.[0-9]\.[0-9]+$'
++        r'^[1-2]\.[0-9]+\.[0-9]+\.[0-9]+$',
++        r'^3\.[0-4]\.[0-9]+\.[0-9]+$',
++        r'^3\.[0-9]\.[0-9]\.[0-9]+$',
++        r'^3\.1[0-9]\.[0-9]\.[0-9]+$',
++        r'^3\.2[0-7]\.[0-9]\.[0-9]+$'
+     ]
+ 
+     cli_args = [('--list-documents', True, None, 'list documents by ID, Name, and Timestamp'),
+diff --git a/src/panes/splash/pane.py b/src/panes/splash/pane.py
+index b0fcc7f..f9e36f5 100644
+--- a/src/panes/splash/pane.py
++++ b/src/panes/splash/pane.py
+@@ -82,11 +82,11 @@ class SplashPane(UIController):
+     }
+ 
+     xochitl_versions = [
+-        '^[1-2]\.[0-9]+\.[0-9]+\.[0-9]+$',
+-        '^3\.[0-4]\.[0-9]+\.[0-9]+$',
+-        '^3\.[0-9]\.[0-9]\.[0-9]+$',
+-        '^3\.1[0-9]\.[0-9]\.[0-9]+$',
+-        '^3\.2[0-7]\.[0-9]\.[0-9]+$'
++        r'^[1-2]\.[0-9]+\.[0-9]+\.[0-9]+$',
++        r'^3\.[0-4]\.[0-9]+\.[0-9]+$',
++        r'^3\.[0-9]\.[0-9]\.[0-9]+$',
++        r'^3\.1[0-9]\.[0-9]\.[0-9]+$',
++        r'^3\.2[0-7]\.[0-9]\.[0-9]+$'
+     ]
+ 
+     @classmethod
+@@ -193,9 +193,9 @@ class SplashPane(UIController):
+         ver = self.model.device_info['osver']
+         cmd = 'cd ' + self.device_sys_path + ' && ' \
+             + '(for f in *.png.bak; do ' \
+-            + '(yes n | cp -i \"\$f\" \"' \
+-              + local_path + '/\${f%.bak}.system_' + ver + '\") && ' \
+-            + '(yes n | cp -i \"\${f%.bak}\" \"' + local_path +'/\${f%.bak}.user\"); ' \
++            + r'(yes n | cp -i "\$f" "' \
++              + local_path + r'/\${f%.bak}.system_' + ver + '\") && ' \
++            + r'(yes n | cp -i "\${f%.bak}" "' + local_path +r'/\${f%.bak}.user"); ' \
+             + 'done)'
+         out, err = self.model.run_cmd('bash -c "' + cmd + '"')
+         if len(err):
+@@ -477,7 +477,7 @@ class SplashPane(UIController):
+         carousel_bak_exists = True if '0' == carousel_bak_exists else False
+ 
+         # Load the carousel images into the list
+-        cmd = '\ls {}/carousel/'.format(self.device_sys_path)
++        cmd = r'\ls {}/carousel/'.format(self.device_sys_path)
+         out, err = self.model.run_cmd(cmd)
+         out = out.strip().splitlines()
+         if len(err):
+diff --git a/src/panes/templates/pane.py b/src/panes/templates/pane.py
+index 352595a..b0ccc9d 100644
+--- a/src/panes/templates/pane.py
++++ b/src/panes/templates/pane.py
+@@ -47,11 +47,11 @@ class TemplatesPane(UIController):
+     ui_filename = Path(adir / bdir / 'templates.ui')
+ 
+     xochitl_versions = [
+-        '^[1-2]\.[0-9]+\.[0-9]+\.[0-9]+$',
+-        '^3\.[0-4]\.[0-9]+\.[0-9]+$',
+-        '^3\.[0-9]\.[0-9]\.[0-9]+$',
+-        '^3\.1[0-9]\.[0-9]\.[0-9]+$',
+-        '^3\.2[0-7]\.[0-9]\.[0-9]+$'
++        r'^[1-2]\.[0-9]+\.[0-9]+\.[0-9]+$',
++        r'^3\.[0-4]\.[0-9]+\.[0-9]+$',
++        r'^3\.[0-9]\.[0-9]\.[0-9]+$',
++        r'^3\.1[0-9]\.[0-9]\.[0-9]+$',
++        r'^3\.2[0-7]\.[0-9]\.[0-9]+$'
+     ]
+ 
+     @classmethod
+@@ -479,7 +479,7 @@ class TemplatesController:
+         # This is duplicated from generic_notebook_type.py. Since it's
+         # only used once, here, for templates -- easier to just copy.
+         def get_sanitized_name(template):
+-            return re.sub('[\/\\\!\@\#\$\%\^\&\*\~\|\:\;\?\`\’\“\'\"]',
++            return re.sub(r'[\/\\\!\@\#\$\%\^\&\*\~\|\:\;\?\`\’\“\'\"]',
+                           '_',
+                           template.get_pretty_name_with_orient() + '.rmt')
+ 
diff --git a/pkgs/by-name/rc/rcu/Fix-urllib-cafile.patch b/pkgs/by-name/rc/rcu/Fix-urllib-cafile.patch
new file mode 100644
index 000000000000..fed8706fa132
--- /dev/null
+++ b/pkgs/by-name/rc/rcu/Fix-urllib-cafile.patch
@@ -0,0 +1,29 @@
+diff --git a/src/panes/about/pane.py b/src/panes/about/pane.py
+index 5e3a456..df2dfe0 100644
+--- a/src/panes/about/pane.py
++++ b/src/panes/about/pane.py
+@@ -31,6 +31,7 @@ from PySide6.QtCore import Qt, QByteArray, QUrl, QSize, \
+ from PySide6.QtGui import QIcon
+ from PySide6.QtWidgets import QMessageBox
+ import urllib.request
++import ssl
+ import hashlib
+ 
+ import certifi # PyInstaller pickup (should be auto-used by urllib)
+@@ -159,14 +160,14 @@ class AboutPane(UIController):
+         log.info('checking for updates')
+         self.window.checkupdates_pushButton.setEnabled(False)
+         with urllib.request.urlopen(type(self).update_url,
+-                                    cafile=certifi.where()) as response:
++                                    context=ssl.create_default_context(cafile=certifi.where())) as response:
+             self.remote_version_body = response.read(100)
+ 
+     def check_for_compat(self, progress_callback=lambda x: ()):
+         log.info('checking for compat')
+         self.window.checkcompat_pushButton.setEnabled(False)
+         with urllib.request.urlopen(type(self).compat_url,
+-                                    cafile=certifi.where()) as response:
++                                    context=ssl.create_default_context(cafile=certifi.where())) as response:
+             self.remote_compat_body = response.read(10000)
+ 
+     def finished_check_for_updates(self, show_mb=True, \
diff --git a/pkgs/by-name/rc/rcu/Port-to-paramiko-4.x.patch b/pkgs/by-name/rc/rcu/Port-to-paramiko-4.x.patch
deleted file mode 100644
index dd8f76c33379..000000000000
--- a/pkgs/by-name/rc/rcu/Port-to-paramiko-4.x.patch
+++ /dev/null
@@ -1,140 +0,0 @@
-diff '--color=auto' -ruN a/src/model/transport.py b/src/model/transport.py
---- a/src/model/transport.py	2025-08-27 17:12:23.761436314 +0200
-+++ b/src/model/transport.py	2025-08-27 17:17:35.723006746 +0200
-@@ -105,7 +105,6 @@
-     MSG_NAMES,
- )
- from paramiko.compress import ZlibCompressor, ZlibDecompressor
--from paramiko.dsskey import DSSKey
- from paramiko.ed25519key import Ed25519Key
- from paramiko.kex_curve25519 import KexCurve25519
- from paramiko.kex_gex import KexGex, KexGexSHA256
-@@ -117,7 +116,6 @@
- from paramiko.message import Message
- from paramiko.packet import Packetizer, NeedRekeyException
- from paramiko.primes import ModulusPack
--from paramiko.py3compat import string_types, long, byte_ord, b, input, PY2
- from paramiko.rsakey import RSAKey
- from paramiko.ecdsakey import ECDSAKey
- from paramiko.server import ServerInterface
-@@ -128,7 +126,7 @@
-     ChannelException,
-     ProxyCommandFailure,
- )
--from paramiko.util import retry_on_signal, ClosingContextManager, clamp_value
-+from paramiko.util import ClosingContextManager, clamp_value
- 
- 
- # for thread cleanup
-@@ -192,7 +190,6 @@
-         "ecdsa-sha2-nistp384",
-         "ecdsa-sha2-nistp521",
-         "ssh-rsa",
--        "ssh-dss",
-     )
-     _preferred_kex = (
-         "ecdh-sha2-nistp256",
-@@ -273,8 +270,6 @@
-     _key_info = {
-         "ssh-rsa": RSAKey,
-         "ssh-rsa-cert-v01@openssh.com": RSAKey,
--        "ssh-dss": DSSKey,
--        "ssh-dss-cert-v01@openssh.com": DSSKey,
-         "ecdsa-sha2-nistp256": ECDSAKey,
-         "ecdsa-sha2-nistp256-cert-v01@openssh.com": ECDSAKey,
-         "ecdsa-sha2-nistp384": ECDSAKey,
-@@ -396,7 +391,7 @@
-         self.active = False
-         self.hostname = None
- 
--        if isinstance(sock, string_types):
-+        if isinstance(sock, str):
-             # convert "host:port" into (host, port)
-             hl = sock.split(":", 1)
-             self.hostname = hl[0]
-@@ -419,7 +414,7 @@
-                     sock = socket.socket(af, socket.SOCK_STREAM)
-                     sock.settimeout(1)
-                     try:
--                        retry_on_signal(lambda: sock.connect((hostname, port)))
-+                        sock.connect((hostname, port))
-                     except socket.error as e:
-                         reason = str(e)
-                     else:
-@@ -542,7 +537,7 @@
-         """
-         Returns a string representation of this object, for debugging.
-         """
--        id_ = hex(long(id(self)) & xffffffff)
-+        id_ = hex(int(id(self)) & xffffffff)
-         out = "<paramiko.Transport at {}".format(id_)
-         if not self.active:
-             out += " (unconnected)"
-@@ -749,11 +744,11 @@
-         as a server, the host key is used to sign certain packets during the
-         SSH2 negotiation, so that the client can trust that we are who we say
-         we are.  Because this is used for signing, the key must contain private
--        key info, not just the public half.  Only one key of each type (RSA or
--        DSS) is kept.
-+        key info, not just the public half.  Only one key of each type (i.e.
-+        RSA) is kept.
- 
-         :param .PKey key:
--            the host key to add, usually an `.RSAKey` or `.DSSKey`.
-+            the host key to add, usually an `.RSAKey`.
-         """
-         self.server_key_dict[key.get_name()] = key
- 
-@@ -763,7 +758,7 @@
-         client, this method will return the negotiated host key.  If only one
-         type of host key was set with `add_server_key`, that's the only key
-         that will ever be returned.  But in cases where you have set more than
--        one type of host key (for example, an RSA key and a DSS key), the key
-+        one type of host key (for example, an RSA key and another key), the key
-         type will be negotiated by the client, and this method will return the
-         key of the type agreed on.  If the host key has not been negotiated
-         yet, ``None`` is returned.  In client mode, the behavior is undefined.
-@@ -1123,7 +1118,7 @@
-         m = Message()
-         m.add_byte(cMSG_IGNORE)
-         if byte_count is None:
--            byte_count = (byte_ord(os.urandom(1)) % 32) + 10
-+            byte_count = (os.urandom(1) % 32) + 10
-         m.add_bytes(os.urandom(byte_count))
-         self._send_user_message(m)
- 
-@@ -1802,7 +1797,7 @@
-     def stop_thread(self):
-         self.active = False
-         self.packetizer.close()
--        if PY2:
-+        if False:
-             # Original join logic; #520 doesn't appear commonly present under
-             # Python 2.
-             while self.is_alive() and self is not threading.current_thread():
-@@ -1909,7 +1904,7 @@
-         m = Message()
-         m.add_mpint(self.K)
-         m.add_bytes(self.H)
--        m.add_byte(b(id))
-+        m.add_byte(id.encode("utf8"))
-         m.add_bytes(self.session_id)
-         # Fallback to SHA1 for kex engines that fail to specify a hex
-         # algorithm, or for e.g. transport tests that don't run kexinit.
-@@ -2037,14 +2032,14 @@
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
diff --git a/pkgs/by-name/rc/rcu/Port-to-paramiko-5.x.patch b/pkgs/by-name/rc/rcu/Port-to-paramiko-5.x.patch
new file mode 100644
index 000000000000..95d6d330dfe8
--- /dev/null
+++ b/pkgs/by-name/rc/rcu/Port-to-paramiko-5.x.patch
@@ -0,0 +1,408 @@
+diff --git a/src/model/transport.py b/src/model/transport.py
+index 0c2ee16..91f7c8f 100644
+--- a/src/model/transport.py
++++ b/src/model/transport.py
+@@ -55,7 +55,6 @@ from cryptography.hazmat.primitives.ciphers import algorithms, Cipher, modes
+ import paramiko
+ from paramiko import util
+ from paramiko.auth_handler import AuthHandler
+-from paramiko.ssh_gss import GSSAuth
+ from paramiko.channel import Channel
+ from paramiko.common import (
+     xffffffff,
+@@ -105,19 +104,15 @@ from paramiko.common import (
+     MSG_NAMES,
+ )
+ from paramiko.compress import ZlibCompressor, ZlibDecompressor
+-from paramiko.dsskey import DSSKey
+ from paramiko.ed25519key import Ed25519Key
+ from paramiko.kex_curve25519 import KexCurve25519
+-from paramiko.kex_gex import KexGex, KexGexSHA256
+-from paramiko.kex_group1 import KexGroup1
+-from paramiko.kex_group14 import KexGroup14, KexGroup14SHA256
++from paramiko.kex_gex import KexGexSHA256
++from paramiko.kex_group14 import KexGroup14SHA256
+ from paramiko.kex_group16 import KexGroup16SHA512
+ from paramiko.kex_ecdh_nist import KexNistp256, KexNistp384, KexNistp521
+-from paramiko.kex_gss import KexGSSGex, KexGSSGroup1, KexGSSGroup14
+ from paramiko.message import Message
+ from paramiko.packet import Packetizer, NeedRekeyException
+ from paramiko.primes import ModulusPack
+-from paramiko.py3compat import string_types, long, byte_ord, b, input, PY2
+ from paramiko.rsakey import RSAKey
+ from paramiko.ecdsakey import ECDSAKey
+ from paramiko.server import ServerInterface
+@@ -128,7 +123,7 @@ from paramiko.ssh_exception import (
+     ChannelException,
+     ProxyCommandFailure,
+ )
+-from paramiko.util import retry_on_signal, ClosingContextManager, clamp_value
++from paramiko.util import ClosingContextManager, clamp_value
+ 
+ 
+ # for thread cleanup
+@@ -192,7 +187,6 @@ class Transport(threading.Thread, ClosingContextManager):
+         "ecdsa-sha2-nistp384",
+         "ecdsa-sha2-nistp521",
+         "ssh-rsa",
+-        "ssh-dss",
+     )
+     _preferred_kex = (
+         "ecdh-sha2-nistp256",
+@@ -201,17 +195,9 @@ class Transport(threading.Thread, ClosingContextManager):
+         "diffie-hellman-group16-sha512",
+         "diffie-hellman-group-exchange-sha256",
+         "diffie-hellman-group14-sha256",
+-        "diffie-hellman-group-exchange-sha1",
+-        "diffie-hellman-group14-sha1",
+-        "diffie-hellman-group1-sha1",
+     )
+     if KexCurve25519.is_available():
+         _preferred_kex = ("curve25519-sha256@libssh.org",) + _preferred_kex
+-    _preferred_gsskex = (
+-        "gss-gex-sha1-toWM5Slw5Ew8Mqkay+al2g==",
+-        "gss-group14-sha1-toWM5Slw5Ew8Mqkay+al2g==",
+-        "gss-group1-sha1-toWM5Slw5Ew8Mqkay+al2g==",
+-    )
+     _preferred_compression = ("none",)
+ 
+     _cipher_info = {
+@@ -273,8 +259,6 @@ class Transport(threading.Thread, ClosingContextManager):
+     _key_info = {
+         "ssh-rsa": RSAKey,
+         "ssh-rsa-cert-v01@openssh.com": RSAKey,
+-        "ssh-dss": DSSKey,
+-        "ssh-dss-cert-v01@openssh.com": DSSKey,
+         "ecdsa-sha2-nistp256": ECDSAKey,
+         "ecdsa-sha2-nistp256-cert-v01@openssh.com": ECDSAKey,
+         "ecdsa-sha2-nistp384": ECDSAKey,
+@@ -286,15 +270,9 @@ class Transport(threading.Thread, ClosingContextManager):
+     }
+ 
+     _kex_info = {
+-        "diffie-hellman-group1-sha1": KexGroup1,
+-        "diffie-hellman-group14-sha1": KexGroup14,
+-        "diffie-hellman-group-exchange-sha1": KexGex,
+         "diffie-hellman-group-exchange-sha256": KexGexSHA256,
+         "diffie-hellman-group14-sha256": KexGroup14SHA256,
+         "diffie-hellman-group16-sha512": KexGroup16SHA512,
+-        "gss-group1-sha1-toWM5Slw5Ew8Mqkay+al2g==": KexGSSGroup1,
+-        "gss-group14-sha1-toWM5Slw5Ew8Mqkay+al2g==": KexGSSGroup14,
+-        "gss-gex-sha1-toWM5Slw5Ew8Mqkay+al2g==": KexGSSGex,
+         "ecdh-sha2-nistp256": KexNistp256,
+         "ecdh-sha2-nistp384": KexNistp384,
+         "ecdh-sha2-nistp521": KexNistp521,
+@@ -319,8 +297,6 @@ class Transport(threading.Thread, ClosingContextManager):
+         sock,
+         default_window_size=DEFAULT_WINDOW_SIZE,
+         default_max_packet_size=DEFAULT_MAX_PACKET_SIZE,
+-        gss_kex=False,
+-        gss_deleg_creds=True,
+         disabled_algorithms=None,
+     ):
+         """
+@@ -362,12 +338,6 @@ class Transport(threading.Thread, ClosingContextManager):
+         :param int default_max_packet_size:
+             sets the default max packet size on the transport. (defaults to
+             32768)
+-        :param bool gss_kex:
+-            Whether to enable GSSAPI key exchange when GSSAPI is in play.
+-            Default: ``False``.
+-        :param bool gss_deleg_creds:
+-            Whether to enable GSSAPI credential delegation when GSSAPI is in
+-            play. Default: ``True``.
+         :param dict disabled_algorithms:
+             If given, must be a dictionary mapping algorithm type to an
+             iterable of algorithm identifiers, which will be disabled for the
+@@ -388,15 +358,13 @@ class Transport(threading.Thread, ClosingContextManager):
+         .. versionchanged:: 1.15
+             Added the ``default_window_size`` and ``default_max_packet_size``
+             arguments.
+-        .. versionchanged:: 1.15
+-            Added the ``gss_kex`` and ``gss_deleg_creds`` kwargs.
+         .. versionchanged:: 2.6
+             Added the ``disabled_algorithms`` kwarg.
+         """
+         self.active = False
+         self.hostname = None
+ 
+-        if isinstance(sock, string_types):
++        if isinstance(sock, str):
+             # convert "host:port" into (host, port)
+             hl = sock.split(":", 1)
+             self.hostname = hl[0]
+@@ -419,7 +387,7 @@ class Transport(threading.Thread, ClosingContextManager):
+                     sock = socket.socket(af, socket.SOCK_STREAM)
+                     sock.settimeout(1)
+                     try:
+-                        retry_on_signal(lambda: sock.connect((hostname, port)))
++                        sock.connect((hostname, port))
+                     except socket.error as e:
+                         reason = str(e)
+                     else:
+@@ -448,16 +416,6 @@ class Transport(threading.Thread, ClosingContextManager):
+         self.host_key_type = None
+         self.host_key = None
+ 
+-        # GSS-API / SSPI Key Exchange
+-        self.use_gss_kex = gss_kex
+-        # This will be set to True if GSS-API Key Exchange was performed
+-        self.gss_kex_used = False
+-        self.kexgss_ctxt = None
+-        self.gss_host = None
+-        if self.use_gss_kex:
+-            self.kexgss_ctxt = GSSAuth("gssapi-keyex", gss_deleg_creds)
+-            self._preferred_kex = self._preferred_gsskex + self._preferred_kex
+-
+         # state used during negotiation
+         self.kex_engine = None
+         self.H = None
+@@ -542,7 +500,7 @@ class Transport(threading.Thread, ClosingContextManager):
+         """
+         Returns a string representation of this object, for debugging.
+         """
+-        id_ = hex(long(id(self)) & xffffffff)
++        id_ = hex(int(id(self)) & xffffffff)
+         out = "<paramiko.Transport at {}".format(id_)
+         if not self.active:
+             out += " (unconnected)"
+@@ -585,40 +543,6 @@ class Transport(threading.Thread, ClosingContextManager):
+         """
+         return SecurityOptions(self)
+ 
+-    def set_gss_host(self, gss_host, trust_dns=True, gssapi_requested=True):
+-        """
+-        Normalize/canonicalize ``self.gss_host`` depending on various factors.
+-
+-        :param str gss_host:
+-            The explicitly requested GSS-oriented hostname to connect to (i.e.
+-            what the host's name is in the Kerberos database.) Defaults to
+-            ``self.hostname`` (which will be the 'real' target hostname and/or
+-            host portion of given socket object.)
+-        :param bool trust_dns:
+-            Indicates whether or not DNS is trusted; if true, DNS will be used
+-            to canonicalize the GSS hostname (which again will either be
+-            ``gss_host`` or the transport's default hostname.)
+-            (Defaults to True due to backwards compatibility.)
+-        :param bool gssapi_requested:
+-            Whether GSSAPI key exchange or authentication was even requested.
+-            If not, this is a no-op and nothing happens
+-            (and ``self.gss_host`` is not set.)
+-            (Defaults to True due to backwards compatibility.)
+-        :returns: ``None``.
+-        """
+-        # No GSSAPI in play == nothing to do
+-        if not gssapi_requested:
+-            return
+-        # Obtain the correct host first - did user request a GSS-specific name
+-        # to use that is distinct from the actual SSH target hostname?
+-        if gss_host is None:
+-            gss_host = self.hostname
+-        # Finally, canonicalize via DNS if DNS is trusted.
+-        if trust_dns and gss_host is not None:
+-            gss_host = socket.getfqdn(gss_host)
+-        # And set attribute for reference later.
+-        self.gss_host = gss_host
+-
+     def start_client(self, event=None, timeout=None):
+         """
+         Negotiate a new SSH2 session as a client.  This is the first step after
+@@ -749,11 +673,11 @@ class Transport(threading.Thread, ClosingContextManager):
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
+@@ -763,7 +687,7 @@ class Transport(threading.Thread, ClosingContextManager):
+         client, this method will return the negotiated host key.  If only one
+         type of host key was set with `add_server_key`, that's the only key
+         that will ever be returned.  But in cases where you have set more than
+-        one type of host key (for example, an RSA key and a DSS key), the key
++        one type of host key (for example, an RSA key and another key), the key
+         type will be negotiated by the client, and this method will return the
+         key of the type agreed on.  If the host key has not been negotiated
+         yet, ``None`` is returned.  In client mode, the behavior is undefined.
+@@ -1123,7 +1047,7 @@ class Transport(threading.Thread, ClosingContextManager):
+         m = Message()
+         m.add_byte(cMSG_IGNORE)
+         if byte_count is None:
+-            byte_count = (byte_ord(os.urandom(1)) % 32) + 10
++            byte_count = (os.urandom(1)[0] % 32) + 10
+         m.add_bytes(os.urandom(byte_count))
+         self._send_user_message(m)
+ 
+@@ -1238,11 +1162,6 @@ class Transport(threading.Thread, ClosingContextManager):
+         username="",
+         password=None,
+         pkey=None,
+-        gss_host=None,
+-        gss_auth=False,
+-        gss_kex=False,
+-        gss_deleg_creds=True,
+-        gss_trust_dns=True,
+     ):
+         """
+         Negotiate an SSH2 session, and optionally verify the server's host key
+@@ -1273,40 +1192,17 @@ class Transport(threading.Thread, ClosingContextManager):
+         :param .PKey pkey:
+             a private key to use for authentication, if you want to use private
+             key authentication; otherwise ``None``.
+-        :param str gss_host:
+-            The target's name in the kerberos database. Default: hostname
+-        :param bool gss_auth:
+-            ``True`` if you want to use GSS-API authentication.
+-        :param bool gss_kex:
+-            Perform GSS-API Key Exchange and user authentication.
+-        :param bool gss_deleg_creds:
+-            Whether to delegate GSS-API client credentials.
+-        :param gss_trust_dns:
+-            Indicates whether or not the DNS is trusted to securely
+-            canonicalize the name of the host being connected to (default
+-            ``True``).
+ 
+         :raises: `.SSHException` -- if the SSH2 negotiation fails, the host key
+             supplied by the server is incorrect, or authentication fails.
+-
+-        .. versionchanged:: 2.3
+-            Added the ``gss_trust_dns`` argument.
+         """
+         if hostkey is not None:
+             self._preferred_keys = [hostkey.get_name()]
+ 
+-        self.set_gss_host(
+-            gss_host=gss_host,
+-            trust_dns=gss_trust_dns,
+-            gssapi_requested=gss_kex or gss_auth,
+-        )
+-
+         self.start_client()
+ 
+         # check host key if we were given one
+-        # If GSS-API Key Exchange was performed, we are not required to check
+-        # the host key.
+-        if (hostkey is not None) and not gss_kex:
++        if hostkey is not None:
+             key = self.get_remote_server_key()
+             if (
+                 key.get_name() != hostkey.get_name()
+@@ -1330,18 +1226,8 @@ class Transport(threading.Thread, ClosingContextManager):
+                 DEBUG, "Host key verified ({})".format(hostkey.get_name())
+             )
+ 
+-        if (pkey is not None) or (password is not None) or gss_auth or gss_kex:
+-            if gss_auth:
+-                self._log(
+-                    DEBUG, "Attempting GSS-API auth... (gssapi-with-mic)"
+-                )  # noqa
+-                self.auth_gssapi_with_mic(
+-                    username, self.gss_host, gss_deleg_creds
+-                )
+-            elif gss_kex:
+-                self._log(DEBUG, "Attempting GSS-API auth... (gssapi-keyex)")
+-                self.auth_gssapi_keyex(username)
+-            elif pkey is not None:
++        if (pkey is not None) or (password is not None):
++            if pkey is not None:
+                 self._log(DEBUG, "Attempting public-key auth...")
+                 self.auth_publickey(username, pkey)
+             else:
+@@ -1668,55 +1554,6 @@ class Transport(threading.Thread, ClosingContextManager):
+ 
+         return self.auth_interactive(username, handler, submethods)
+ 
+-    def auth_gssapi_with_mic(self, username, gss_host, gss_deleg_creds):
+-        """
+-        Authenticate to the Server using GSS-API / SSPI.
+-
+-        :param str username: The username to authenticate as
+-        :param str gss_host: The target host
+-        :param bool gss_deleg_creds: Delegate credentials or not
+-        :return: list of auth types permissible for the next stage of
+-                 authentication (normally empty)
+-        :raises: `.BadAuthenticationType` -- if gssapi-with-mic isn't
+-            allowed by the server (and no event was passed in)
+-        :raises:
+-            `.AuthenticationException` -- if the authentication failed (and no
+-            event was passed in)
+-        :raises: `.SSHException` -- if there was a network error
+-        """
+-        if (not self.active) or (not self.initial_kex_done):
+-            # we should never try to authenticate unless we're on a secure link
+-            raise SSHException("No existing session")
+-        my_event = threading.Event()
+-        self.auth_handler = AuthHandler(self)
+-        self.auth_handler.auth_gssapi_with_mic(
+-            username, gss_host, gss_deleg_creds, my_event
+-        )
+-        return self.auth_handler.wait_for_response(my_event)
+-
+-    def auth_gssapi_keyex(self, username):
+-        """
+-        Authenticate to the server with GSS-API/SSPI if GSS-API kex is in use.
+-
+-        :param str username: The username to authenticate as.
+-        :returns:
+-            a list of auth types permissible for the next stage of
+-            authentication (normally empty)
+-        :raises: `.BadAuthenticationType` --
+-            if GSS-API Key Exchange was not performed (and no event was passed
+-            in)
+-        :raises: `.AuthenticationException` --
+-            if the authentication failed (and no event was passed in)
+-        :raises: `.SSHException` -- if there was a network error
+-        """
+-        if (not self.active) or (not self.initial_kex_done):
+-            # we should never try to authenticate unless we're on a secure link
+-            raise SSHException("No existing session")
+-        my_event = threading.Event()
+-        self.auth_handler = AuthHandler(self)
+-        self.auth_handler.auth_gssapi_keyex(username, my_event)
+-        return self.auth_handler.wait_for_response(my_event)
+-
+     def set_log_channel(self, name):
+         """
+         Set the channel for this transport's logging.  The default is
+@@ -1802,7 +1639,7 @@ class Transport(threading.Thread, ClosingContextManager):
+     def stop_thread(self):
+         self.active = False
+         self.packetizer.close()
+-        if PY2:
++        if False:
+             # Original join logic; #520 doesn't appear commonly present under
+             # Python 2.
+             while self.is_alive() and self is not threading.current_thread():
+@@ -1909,7 +1746,7 @@ class Transport(threading.Thread, ClosingContextManager):
+         m = Message()
+         m.add_mpint(self.K)
+         m.add_bytes(self.H)
+-        m.add_byte(b(id))
++        m.add_byte(id.encode("utf8"))
+         m.add_bytes(self.session_id)
+         # Fallback to SHA1 for kex engines that fail to specify a hex
+         # algorithm, or for e.g. transport tests that don't run kexinit.
+@@ -2044,7 +1881,7 @@ class Transport(threading.Thread, ClosingContextManager):
+             self._log(DEBUG, "starting thread (client mode): {}".format(tid))
+         try:
+             try:
+-                self.packetizer.write_all(b(self.local_version + "\r\n"))
++                self.packetizer.write_all((self.local_version + "\r\n").encode("utf8"))
+                 self._log(
+                     DEBUG,
+                     "Local version/idstring: {}".format(self.local_version),
+@@ -2264,7 +2101,6 @@ class Transport(threading.Thread, ClosingContextManager):
+             self.clear_to_send.clear()
+         finally:
+             self.clear_to_send_lock.release()
+-        self.gss_kex_used = False
+         self.in_kex = True
+         if self.server_mode:
+             mp_required_prefix = "diffie-hellman-group-exchange-sha"
diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 8432db8ced65..2d807edb31b4 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -19,7 +19,7 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "rcu";
-  version = "5.1.0";
+  version = "5.1.1";
 
   pyproject = false;
 
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication rec {
     let
       src-tarball = requireFile {
         name = "rcu-${version}-source.tar.gz";
-        hash = "sha256-s5cqUu2hJEHpLVUwTbNYLQCNXMjv0vFGzQb041+XEqA=";
+        hash = "sha256-6O2WULD4QAq20ax67gcr8DoNWehoIoFc1LGXFxROTLA=";
         url = "https://www.davisr.me/projects/rcu/";
         meta = {
           # `requireFile` sets `lib.licenses.unfree` by default
@@ -41,8 +41,19 @@ python3Packages.buildPythonApplication rec {
       ln -s ${src-tarball} $out/src
     '';
 
+  # RCU officially targets older dependency versions. We apply these patches to
+  # keep the application working securely with the modern nixpkgs environment.
+  # These compatibility patches have been submitted upstream to the RCU developer via email.
+  #
+  # - Port-to-paramiko-5.x.patch: RCU vendors an old `transport.py` from paramiko.
+  #   This patch removes references to GSSAPI and SHA-1 Key Exchanges that were dropped in paramiko 5.0.0.
+  # - Fix-urllib-cafile.patch: Replaces the `cafile` kwarg in urllib (removed in Python 3.10) with an ssl context to fix the updater.
+  # - Fix-Python-SyntaxWarnings.patch: Converts regex strings with invalid escapes to raw strings to fix Python 3.12+ warnings.
+  #   Without this patch, these invalid escape sequences will become hard SyntaxErrors in Python 3.16.
   patches = [
-    ./Port-to-paramiko-4.x.patch
+    ./Port-to-paramiko-5.x.patch
+    ./Fix-urllib-cafile.patch
+    ./Fix-Python-SyntaxWarnings.patch
   ];
 
   postPatch = ''
