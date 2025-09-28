From: "seike" <seike@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rpki-client: init at 9.6
Date: Sun, 28 Sep 2025 14:15:24 +0000
Message-ID: <446920.patch.bfa03a75171a@nixpkgs.nixlore.dev>
In-Reply-To: <446920@nixpkgs.nixlore.dev>
References: <446920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446920/commits/bfa03a75171a11489b21efc287c74ebd4ec971e1
X-GitHub-Login: seikeundso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpki-client/package.nix | 65 +++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/rp/rpki-client/package.nix

diff --git a/pkgs/by-name/rp/rpki-client/package.nix b/pkgs/by-name/rp/rpki-client/package.nix
new file mode 100644
index 000000000000..9ffb0cc26377
--- /dev/null
+++ b/pkgs/by-name/rp/rpki-client/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  libtool,
+  expat,
+  zlib,
+  libressl,
+  openssl,
+  rsync,
+  m4,
+  bison,
+}:
+
+let
+  openbsd = fetchFromGitHub {
+    name = "portable";
+    owner = "rpki-client";
+    repo = "rpki-client-openbsd";
+    rev = "master";
+    sha256 = "sha256-mdg2gbwG+sm+a3HtLhzVy1pHtuTf8RmkrQFq5yKfrKA=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "rpki-client";
+  version = "9.6";
+
+  src = fetchFromGitHub {
+    owner = "rpki-client";
+    repo = "rpki-client-portable";
+    rev = version;
+    sha256 = "sha256-emwYvo4sayLOBMLuqwk+HiJfyZ+UsVh4wZsk6ol0k1M=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    expat
+    zlib
+    libressl
+    openssl
+    rsync
+    m4
+    bison
+  ];
+
+  preConfigure = ''
+    mkdir ./openbsd
+    cp -r ${openbsd}/* ./openbsd/
+    chmod -R +w ./openbsd
+    ./autogen.sh
+  '';
+
+  meta = with lib; {
+    description = "rpki-client is a FREE, easy-to-use implementation of the Resource Public Key Infrastructure (RPKI) for Relying Parties (RP) to facilitate validation of BGP announcements";
+    license = licenses.isc;
+    homepage = "https://rpki-client.org";
+    maintainers = with maintainers; [ seike ];
+    platforms = platforms.linux;
+  };
+}
+
