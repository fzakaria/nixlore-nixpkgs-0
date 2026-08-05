From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.thingqconnect: fix csr generation
Date: Wed, 05 Aug 2026 17:38:46 +0000
Message-ID: <549606.patch.1fd7e8b70876@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/1fd7e8b708764b5c9ee4a8fbc26b20902de3deab
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke in the pyopenssl 26.3.0 update, which remove various APIs.
---
 .../thinqconnect/csr-generation-fix.patch     | 69 +++++++++++++++++++
 .../python-modules/thinqconnect/default.nix   |  5 ++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/thinqconnect/csr-generation-fix.patch

diff --git a/pkgs/development/python-modules/thinqconnect/csr-generation-fix.patch b/pkgs/development/python-modules/thinqconnect/csr-generation-fix.patch
new file mode 100644
index 000000000000..165d35b2bf81
--- /dev/null
+++ b/pkgs/development/python-modules/thinqconnect/csr-generation-fix.patch
@@ -0,0 +1,69 @@
+From 7192a5658ac5b4b58a26a67c1d6b758fd88cb68e Mon Sep 17 00:00:00 2001
+From: Markus Tuominen <3738613+Markus98@users.noreply.github.com>
+Date: Fri, 17 Jul 2026 12:18:05 +0300
+Subject: [PATCH] Replace pyOpenSSL with cryptography for CSR generation
+
+---
+ setup.py                    |  2 +-
+ thinqconnect/mqtt_client.py | 26 ++++++++++++++++----------
+ 2 files changed, 17 insertions(+), 11 deletions(-)
+
+diff --git a/setup.py b/setup.py
+index d316c39..e21c98e 100644
+--- a/setup.py
++++ b/setup.py
+@@ -24,7 +24,7 @@
+     python_requires=">=3.10",
+     long_description=long_description,
+     long_description_content_type="text/markdown",
+-    install_requires=["aiohttp>=3.14.0", "awsiotsdk", "pyOpenSSL"],
++    install_requires=["aiohttp>=3.14.0", "awsiotsdk", "cryptography"],
+     classifiers=[
+         "Programming Language :: Python :: 3",
+         "License :: OSI Approved :: Apache Software License",
+diff --git a/thinqconnect/mqtt_client.py b/thinqconnect/mqtt_client.py
+index a6a9049..e97aade 100644
+--- a/thinqconnect/mqtt_client.py
++++ b/thinqconnect/mqtt_client.py
+@@ -15,7 +15,10 @@
+ from aiohttp import ClientTimeout, request
+ from awscrt import io, mqtt
+ from awsiot import mqtt_connection_builder
+-from OpenSSL import crypto
++from cryptography import x509
++from cryptography.hazmat.primitives import hashes, serialization
++from cryptography.hazmat.primitives.asymmetric import rsa
++from cryptography.x509.oid import NameOID
+ 
+ from .thinq_api import ThinQApi
+ 
+@@ -157,17 +160,20 @@ async def generate_csr(self) -> bool:
+ 
+         self.bytes_root_ca = cert_data.encode("utf-8")
+ 
+-        key = crypto.PKey()
+-        key.generate_key(crypto.TYPE_RSA, PRIVATE_KEY_SIZE)
+-        key_pem = crypto.dump_privatekey(crypto.FILETYPE_PEM, key).decode("utf-8")
+-        self.bytes_private_key = key_pem.encode("utf-8")
++        key = rsa.generate_private_key(public_exponent=65537, key_size=PRIVATE_KEY_SIZE)
++        self.bytes_private_key = key.private_bytes(
++            serialization.Encoding.PEM,
++            serialization.PrivateFormat.PKCS8,
++            serialization.NoEncryption(),
++        )
+ 
+-        csr = crypto.X509Req()
+-        csr.get_subject().CN = "lg_thinq"
+-        csr.set_pubkey(key)
+-        csr.sign(key, "sha512")
++        csr = (
++            x509.CertificateSigningRequestBuilder()
++            .subject_name(x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "lg_thinq")]))
++            .sign(key, hashes.SHA512())
++        )
+ 
+-        csr_pem = crypto.dump_certificate_request(crypto.FILETYPE_PEM, csr).decode(encoding="utf-8")
++        csr_pem = csr.public_bytes(serialization.Encoding.PEM).decode(encoding="utf-8")
+         self.csr_str = (
+             re.search(
+                 r"-+BEGIN CERTIFICATE REQUEST-+\s+(.*?)\s+-+END CERTIFICATE REQUEST-+",
diff --git a/pkgs/development/python-modules/thinqconnect/default.nix b/pkgs/development/python-modules/thinqconnect/default.nix
index d8b1a1a566a9..1dd58fcfbfab 100644
--- a/pkgs/development/python-modules/thinqconnect/default.nix
+++ b/pkgs/development/python-modules/thinqconnect/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-0efPQ0fvBLi+Bp+JbBMRJPYFqRKBVpPQFyQ9rvHpEnY=";
   };
 
+  patches = [
+    # https://github.com/thinq-connect/pythinqconnect/pull/48
+    ./csr-generation-fix.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
