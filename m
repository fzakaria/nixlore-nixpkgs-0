From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] libcups3: init at 3.0.2 early alpha
Date: Thu, 02 Jul 2026 19:21:45 +0000
Message-ID: <537916.patch.1e44d97ddef8@nixpkgs.nixlore.dev>
In-Reply-To: <537916@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916/commits/1e44d97ddef89f614f6722d5b48e2785ed6ba4de
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcups3/package.nix | 77 ++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/li/libcups3/package.nix

diff --git a/pkgs/by-name/li/libcups3/package.nix b/pkgs/by-name/li/libcups3/package.nix
new file mode 100644
index 000000000000..cd8e7345fe47
--- /dev/null
+++ b/pkgs/by-name/li/libcups3/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  zlib,
+  gnutls,
+  avahi,
+  libpng,
+  libiconv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libcups3";
+  version = "3.0.2";
+
+  src = fetchFromGitHub {
+    owner = "nick-linux8";
+    repo = "libcups";
+    rev = "09d7031cb04d2a950619b63959a4db95623bb63f";
+    # PDFio is a required git submodule; upstream explicitly documents the
+    # GitHub zip archive as broken because it omits it.
+    fetchSubmodules = true;
+    hash = "sha256-S6V7QeEuTBGsH2g9tmKTb6hBr1Tnf6L9gp3kgJ1ZZPM=";
+  };
+
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  # Without this, the generic builder's default --sysconfdir=$out/etc gets
+  # compiled into CUPS_SERVERROOT, so client.conf lookups resolve to an
+  # immutable store path instead of the real /etc/cups - meaning no
+  # libcups3-linked app (Firefox, GTK print dialogs, etc.) can ever be
+  # pointed at the cups-local socket via client.conf.
+  configureFlags = [ "--sysconfdir=/etc" ];
+
+  buildInputs = [
+    zlib.dev
+    gnutls
+    avahi
+    libpng.dev
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isLinux) libiconv;
+
+  strictDeps = true;
+
+  env = {
+    NIX_LDFLAGS = "-lpng16";
+  };
+
+  postPatch = ''
+    sed -i '/test -x \/usr\/sbin\/ldconfig/d' cups/Makefile
+  '';
+
+  postConfigure = ''
+    if [ -f pdfio/pdfio.pc ]; then
+      sed -i '/^Requires.*libpng/d; /^Requires.*zlib/d' pdfio/pdfio.pc
+    fi
+  '';
+
+  meta = {
+    description = "OpenPrinting CUPS 3.x library and IPP/HTTP client tools";
+    homepage = "https://github.com/OpenPrinting/libcups";
+    changelog = "https://github.com/OpenPrinting/libcups/blob/v${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
