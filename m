From: "dniku" <spinner_eardrum721@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deluge: vendor certificate generation patch
Date: Sat, 01 Aug 2026 10:07:01 +0000
Message-ID: <548035.patch.75ea1b89d495@nixpkgs.nixlore.dev>
In-Reply-To: <548035@nixpkgs.nixlore.dev>
References: <548035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548035/commits/75ea1b89d495fbb9d16043f1048ba386c8778e42
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/deluge/default.nix         |  8 +-
 ...ace-pyopenssl-certificate-generation.patch | 80 +++++++++++++++++++
 2 files changed, 82 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/networking/p2p/deluge/replace-pyopenssl-certificate-generation.patch

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 6c08c8624e89..82429bc91856 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchpatch,
   fetchurl,
   intltool,
   libtorrent-rasterbar,
@@ -32,11 +31,8 @@ let
       };
 
       patches = [
-        (fetchpatch {
-          name = "deluge-replace-pyopenssl-certificate-generation.patch";
-          url = "https://github.com/deluge-torrent/deluge/commit/b763626ce88f9f9b82616de0a29087fde6d8828f.patch";
-          hash = "sha256-EtHcdZU1nCmLFrZiysoazRu9657NnuIbFdwRMhAWjI0=";
-        })
+        # https://github.com/deluge-torrent/deluge/pull/514
+        ./replace-pyopenssl-certificate-generation.patch
       ];
 
       propagatedBuildInputs =
diff --git a/pkgs/applications/networking/p2p/deluge/replace-pyopenssl-certificate-generation.patch b/pkgs/applications/networking/p2p/deluge/replace-pyopenssl-certificate-generation.patch
new file mode 100644
index 000000000000..65ea31391f23
--- /dev/null
+++ b/pkgs/applications/networking/p2p/deluge/replace-pyopenssl-certificate-generation.patch
@@ -0,0 +1,80 @@
+--- a/deluge/crypto_utils.py
++++ b/deluge/crypto_utils.py
+@@ -8,8 +8,12 @@
+
+ import os
+ import stat
++from datetime import datetime, timedelta, timezone
+
+-from OpenSSL import crypto
++from cryptography import x509
++from cryptography.hazmat.primitives import hashes, serialization
++from cryptography.hazmat.primitives.asymmetric import rsa
++from cryptography.x509.oid import NameOID
+ from OpenSSL.crypto import FILETYPE_PEM
+ from twisted.internet.ssl import (
+     AcceptableCiphers,
+@@ -102,35 +106,35 @@
+     """
+     This method generates a new SSL key/cert.
+     """
+-    digest = 'sha256'
+-
+     # Generate key pair
+-    pkey = crypto.PKey()
+-    pkey.generate_key(crypto.TYPE_RSA, 2048)
+-
+-    # Generate cert request
+-    req = crypto.X509Req()
+-    subj = req.get_subject()
+-    setattr(subj, 'CN', 'Deluge Daemon')
+-    req.set_pubkey(pkey)
+-    req.sign(pkey, digest)
++    pkey = rsa.generate_private_key(public_exponent=65537, key_size=2048)
+
+     # Generate certificate
+-    cert = crypto.X509()
+-    cert.set_serial_number(0)
+-    cert.gmtime_adj_notBefore(0)
+-    cert.gmtime_adj_notAfter(60 * 60 * 24 * 365 * 3)  # Three Years
+-    cert.set_issuer(req.get_subject())
+-    cert.set_subject(req.get_subject())
+-    cert.set_pubkey(req.get_pubkey())
+-    cert.sign(pkey, digest)
+-
+-    # Write out files
++    subject = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, 'Deluge Daemon')])
++    now = datetime.now(timezone.utc)
++    cert = (
++        x509.CertificateBuilder()
++        .subject_name(subject)
++        .issuer_name(subject)
++        .public_key(pkey.public_key())
++        .serial_number(x509.random_serial_number())
++        .not_valid_before(now)
++        .not_valid_after(now + timedelta(days=365 * 3))  # Three Years
++        .sign(pkey, hashes.SHA256())
++    )
++
+     ssl_dir = deluge.configmanager.get_config_dir('ssl')
+-    with open(os.path.join(ssl_dir, 'daemon.pkey'), 'wb') as _file:
+-        _file.write(crypto.dump_privatekey(crypto.FILETYPE_PEM, pkey))
+-    with open(os.path.join(ssl_dir, 'daemon.cert'), 'wb') as _file:
+-        _file.write(crypto.dump_certificate(crypto.FILETYPE_PEM, cert))
+-    # Make the files only readable by this user
+-    for f in ('daemon.pkey', 'daemon.cert'):
+-        os.chmod(os.path.join(ssl_dir, f), stat.S_IREAD | stat.S_IWRITE)
++    files = {
++        'daemon.pkey': pkey.private_bytes(
++            encoding=serialization.Encoding.PEM,
++            format=serialization.PrivateFormat.PKCS8,
++            encryption_algorithm=serialization.NoEncryption(),
++        ),
++        'daemon.cert': cert.public_bytes(serialization.Encoding.PEM),
++    }
++    for name, data in files.items():
++        path = os.path.join(ssl_dir, name)
++        fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, stat.S_IRUSR | stat.S_IWUSR)
++        with os.fdopen(fd, 'wb') as _file:
++            _file.write(data)
++        os.chmod(path, stat.S_IRUSR | stat.S_IWUSR)
