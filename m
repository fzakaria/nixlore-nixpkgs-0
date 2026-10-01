From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.snitun: fix python 3.14.8 compat
Date: Thu, 01 Oct 2026 20:47:33 +0000
Message-ID: <569174.patch.67965fad14a9@nixpkgs.nixlore.dev>
In-Reply-To: <569174@nixpkgs.nixlore.dev>
References: <569174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569174/commits/67965fad14a95e3cb084b9a64ca7a18c48798c57
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snitun/default.nix         |  5 ++++
 .../snitun/python-3.14.8-compat.patch         | 24 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/snitun/python-3.14.8-compat.patch

diff --git a/pkgs/development/python-modules/snitun/default.nix b/pkgs/development/python-modules/snitun/default.nix
index 09eab22a038b..b3f009956444 100644
--- a/pkgs/development/python-modules/snitun/default.nix
+++ b/pkgs/development/python-modules/snitun/default.nix
@@ -24,6 +24,11 @@ buildPythonPackage rec {
     hash = "sha256-l7iXTXY6Dq1LV4ju6/WlipTSeybne33tiFYiwgy+DuM=";
   };
 
+  patches = [
+    # required server_hostname for client connections
+    ./python-3.14.8-compat.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'version = "0.0.0"' 'version = "${version}"'
diff --git a/pkgs/development/python-modules/snitun/python-3.14.8-compat.patch b/pkgs/development/python-modules/snitun/python-3.14.8-compat.patch
new file mode 100644
index 000000000000..d1467ca1f1b3
--- /dev/null
+++ b/pkgs/development/python-modules/snitun/python-3.14.8-compat.patch
@@ -0,0 +1,24 @@
+diff --git a/tests/client/helpers.py b/tests/client/helpers.py
+index f3b2467..279d219 100644
+--- a/tests/client/helpers.py
++++ b/tests/client/helpers.py
+@@ -124,6 +124,7 @@ class ChannelConnector(BaseConnector):
+                 protocol,
+                 self._ssl_context,
+                 server_side=False,
++                server_hostname=req.host,
+             )
+         except MultiplexerTransportClose as ex:
+             raise ClientConnectorError(
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 1ff805f..021bb8c 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -630,6 +630,7 @@ async def snitun_loopback(
+             server_protocol,
+             client_ssl_context,
+             server_side=False,
++            server_hostname="localhost",
+         )
+         assert tls_wrapped_server_transport is not None, "Failed to start TLS"
+         server_protocol.connection_made(tls_wrapped_server_transport)
