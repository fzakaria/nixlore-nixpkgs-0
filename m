From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpki-client: init at 9.8
Date: Sun, 07 Jun 2026 17:22:01 +0000
Message-ID: <529204.patch.9bfd4bd1dbf4@nixpkgs.nixlore.dev>
In-Reply-To: <529204@nixpkgs.nixlore.dev>
References: <529204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529204/commits/9bfd4bd1dbf44ee2cfc0fc9f3f6a022fd9a5580d
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit initializes [rpki-client](https://rpki-client) at version
9.8.

rpki-client is OpenBSDs implementation of RPKI and tightly integrated
into OpenBGPD, for which we already have a package too.

The portable version also supports output formats supported by other
routing daemons, such as BIRD.
---
 pkgs/by-name/rp/rpki-client/package.nix | 59 +++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/rp/rpki-client/package.nix

diff --git a/pkgs/by-name/rp/rpki-client/package.nix b/pkgs/by-name/rp/rpki-client/package.nix
new file mode 100644
index 000000000000..7c21cc8de7f2
--- /dev/null
+++ b/pkgs/by-name/rp/rpki-client/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  clangStdenv,
+  fetchurl,
+  makeWrapper,
+
+  expat,
+  libressl,
+  cacert,
+  openrsync,
+  zlib,
+}:
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "rpki-client";
+  version = "9.8";
+
+  src = fetchurl {
+    url = "mirror://openbsd/rpki-client/rpki-client-${finalAttrs.version}.tar.gz";
+    hash = "sha256-QpIKrFr9CZYXP7n3hIaRosSd0jTk8QR4gIwapHViCGE=";
+  };
+
+  nativeBuildInputs = [
+    # We need the openrsync binary as a native build input so we can make the
+    # ./configure script happy.
+    openrsync
+
+    makeWrapper
+  ];
+
+  buildInputs = [
+    # We need OpenSSL and libtls, both provided by LibreSSL.
+    libressl
+
+    expat
+    zlib
+  ];
+
+  # Override the prefix during the build because the binary would otherwise
+  # contain hard-coded paths to the nix store for mutable resources, such as
+  # sockets or cache.
+  buildFlags = [ "prefix=" ];
+
+  # Create a wrapper that includes openrsync in the path, as rpki-client invokes
+  # openrsync for syncing purposes.
+  postFixup = ''
+    wrapProgram $out/bin/rpki-client  \
+      --prefix PATH : ${lib.makeBinPath [ openrsync ]}
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  meta = {
+    description = "Free implementation of the Resource Public Key Infrastructure (RPKI) for Relying Parties (RP) to facilitate validation of BGP announcements.";
+    license = lib.licenses.isc;
+    homepage = "http://www.rpki-client.org/";
+    maintainers = with lib.maintainers; [ cvengler ];
+    platforms = lib.platforms.all;
+  };
+})
