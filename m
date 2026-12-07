From: "Dale Morgan" <mr.defender@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvhdi: init at 20260901
Date: Mon, 07 Dec 2026 02:03:55 +0000
Message-ID: <598554.patch.651291f81ddd@nixpkgs.nixlore.dev>
In-Reply-To: <598554@nixpkgs.nixlore.dev>
References: <598554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598554/commits/651291f81ddd33e3e1da1d0952d68c97ccc33a5f
X-GitHub-Login: declarative-dale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/li/libvhdi/package.nix           | 95 +++++++++++++++++++
 .../li/libvhdi/tests/make-fixed-vhd.py        | 36 +++++++
 pkgs/by-name/li/libvhdi/tests/read-vhd.c      | 39 ++++++++
 3 files changed, 170 insertions(+)
 create mode 100644 pkgs/by-name/li/libvhdi/package.nix
 create mode 100644 pkgs/by-name/li/libvhdi/tests/make-fixed-vhd.py
 create mode 100644 pkgs/by-name/li/libvhdi/tests/read-vhd.c

diff --git a/pkgs/by-name/li/libvhdi/package.nix b/pkgs/by-name/li/libvhdi/package.nix
new file mode 100644
index 000000000000..75812db3b0dd
--- /dev/null
+++ b/pkgs/by-name/li/libvhdi/package.nix
@@ -0,0 +1,95 @@
+# SPDX-License-Identifier: Apache-2.0
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoconf,
+  fuse3,
+  pkg-config,
+  zlib,
+  runCommandCC,
+  python3,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libvhdi";
+  version = "20260901";
+
+  src = fetchurl {
+    url = "https://github.com/libyal/libvhdi/releases/download/${finalAttrs.version}/libvhdi-alpha-${finalAttrs.version}.tar.gz";
+    hash = "sha256-tcbxC5S96luQL8dKmE8K5MKbm7JPgbYxjFs41gu6JPI=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    fuse3
+    zlib
+  ];
+
+  configureFlags = [
+    "--enable-python=no"
+    "--with-libfuse=yes"
+    "--enable-multi-threading-support"
+    "--enable-wide-character-type"
+  ];
+
+  enableParallelBuilding = true;
+  doCheck = true;
+  nativeCheckInputs = [ autoconf ];
+  preCheck = ''
+    patchShebangs tests
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out/bin/vhdiinfo" -V
+    "$out/bin/vhdimount" -V
+    readelf -d "$out/bin/vhdimount" > vhdimount.dynamic
+    grep -F 'Shared library: [libfuse3.so.' vhdimount.dynamic
+    if grep -Fq 'Shared library: [libfuse.so.' vhdimount.dynamic; then
+      echo 'vhdimount unexpectedly links to FUSE 2' >&2
+      exit 1
+    fi
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    fuseBackend = "fuse3";
+    updateScript = nix-update-script { };
+    tests.fixed-vhd =
+      runCommandCC "libvhdi-test-fixed-vhd"
+        {
+          nativeBuildInputs = [
+            pkg-config
+            python3
+          ];
+          buildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          python3 ${./tests/make-fixed-vhd.py} fixture.vhd
+          ${lib.getExe finalAttrs.finalPackage} fixture.vhd > vhdiinfo.txt
+          grep -E 'Disk type[[:space:]]*:[[:space:]]*Fixed$' vhdiinfo.txt
+
+          $CC -Wall -Wextra -Werror $(pkg-config --cflags libvhdi) \
+            ${./tests/read-vhd.c} -o read-vhd $(pkg-config --libs libvhdi)
+          ./read-vhd fixture.vhd
+          touch "$out"
+        '';
+  };
+
+  meta = {
+    description = "Library and tools to access VHD and VHDX images";
+    homepage = "https://github.com/libyal/libvhdi";
+    changelog = "https://github.com/libyal/libvhdi/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.declarative-dale ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "vhdiinfo";
+    pkgConfigModules = [ "libvhdi" ];
+  };
+})
diff --git a/pkgs/by-name/li/libvhdi/tests/make-fixed-vhd.py b/pkgs/by-name/li/libvhdi/tests/make-fixed-vhd.py
new file mode 100644
index 000000000000..b67cba2f1c2c
--- /dev/null
+++ b/pkgs/by-name/li/libvhdi/tests/make-fixed-vhd.py
@@ -0,0 +1,36 @@
+from pathlib import Path
+import struct
+import sys
+
+
+def make_fixed_vhd(path):
+    # A fixed VHD is the raw disk followed by a 512-byte big-endian footer.
+    disk = bytearray(512 * 4 * 17)
+    marker = b"nixpkgs VHD\n"
+    disk[510 : 510 + len(marker)] = marker
+
+    footer = bytearray(
+        struct.pack(
+            ">8sIIQI4sI4sQQHBBII16sB427x",
+            b"conectix",
+            2,  # Reserved features bit.
+            0x00010000,  # Format version 1.0.
+            0xFFFFFFFFFFFFFFFF,  # No dynamic header.
+            0,  # Seconds since 2000-01-01 UTC.
+            b"nix ",
+            0x00010000,  # Creator version 1.0.
+            b"Wi2k",
+            len(disk),  # Original disk size.
+            len(disk),  # Current disk size.
+            1, 4, 17,  # Cylinders, heads, sectors per track.
+            2,  # Fixed disk type.
+            0,  # Checksum placeholder.
+            bytes.fromhex("00112233445566778899aabbccddeeff"),
+            0,  # No saved state.
+        )
+    )
+    struct.pack_into(">I", footer, 64, ~sum(footer) & 0xFFFFFFFF)
+    path.write_bytes(disk + footer)
+
+
+make_fixed_vhd(Path(sys.argv[1]))
diff --git a/pkgs/by-name/li/libvhdi/tests/read-vhd.c b/pkgs/by-name/li/libvhdi/tests/read-vhd.c
new file mode 100644
index 000000000000..3458ba12584f
--- /dev/null
+++ b/pkgs/by-name/li/libvhdi/tests/read-vhd.c
@@ -0,0 +1,39 @@
+#include <libvhdi.h>
+#include <stdio.h>
+#include <string.h>
+
+int main(int argc, char *argv[])
+{
+    const char expected[] = "nixpkgs VHD\n";
+    char data[sizeof(expected) - 1];
+    size64_t media_size = 0;
+    libvhdi_file_t *file = NULL;
+    libvhdi_error_t *error = NULL;
+
+    if (argc != 2) {
+        fprintf(stderr, "Usage: %s IMAGE\n", argv[0]);
+        return 1;
+    }
+
+    if (libvhdi_check_file_signature(argv[1], &error) != 1 ||
+        libvhdi_file_initialize(&file, &error) != 1 ||
+        libvhdi_file_open(file, argv[1], libvhdi_get_access_flags_read(), &error) != 1 ||
+        libvhdi_file_get_media_size(file, &media_size, &error) != 1 ||
+        libvhdi_file_read_buffer_at_offset(file, data, sizeof(data), 510, &error) != (ssize_t)sizeof(data) ||
+        libvhdi_file_close(file, &error) != 0 ||
+        libvhdi_file_free(&file, &error) != 1) {
+        fprintf(stderr, "Unable to read the fixed VHD fixture\n");
+        if (error != NULL) {
+            libvhdi_error_backtrace_fprint(error, stderr);
+            libvhdi_error_free(&error);
+        }
+        return 1;
+    }
+
+    if (media_size != 512 * 4 * 17 || memcmp(data, expected, sizeof(data)) != 0) {
+        fprintf(stderr, "Fixed VHD media size or contents do not match the fixture\n");
+        return 1;
+    }
+
+    return 0;
+}
