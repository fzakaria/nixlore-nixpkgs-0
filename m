From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netgen-vlsi: init at 1.5.314
Date: Wed, 07 Jan 2026 16:31:50 +0000
Message-ID: <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
In-Reply-To: <477797@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797/commits/2becf50c5f400895de3d6316847d75e9db26bd08
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ne/netgen-vlsi/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ne/netgen-vlsi/package.nix

diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
new file mode 100644
index 000000000000..f878476fd6cf
--- /dev/null
+++ b/pkgs/by-name/ne/netgen-vlsi/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  tcl,
+  tk,
+  m4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netgen";
+  version = "1.5.314";
+
+  src = fetchFromGitHub {
+    owner = "RTimothyEdwards";
+    repo = "netgen";
+    tag = finalAttrs.version;
+    hash = "sha256-g8d/faYjhL6WXSShqWn9n+4cUJ8qKtqyEgyIRsrHo5o=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    m4
+  ];
+
+  buildInputs = [
+    tcl
+    tk
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
+
+  configureFlags = [
+    "--with-tcl=${lib.getLib tcl}/lib"
+    "--with-tk=${lib.getLib tk}/lib"
+  ];
+
+  # Netgen generates a wrapper script with a hardcoded /bin/bash shebang.
+  # We fix it here because patchShebangs sometimes misses it in post-install.
+  postFixup = ''
+    sed -i "1s|#!/bin/bash|#!${stdenv.shell}|" $out/bin/netgen
+  '';
+
+  meta = {
+    description = "LVS tool for VLSI circuit netlists";
+    mainProgram = "netgen";
+    homepage = "https://github.com/RTimothyEdwards/netgen";
+    license = lib.licenses.gpl1Only;
+    maintainers = [ lib.maintainers.gonsolo ];
+  };
+})
