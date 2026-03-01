From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: default temp directory to /tmp if too long
Date: Sun, 01 Mar 2026 11:50:10 +0000
Message-ID: <495501.patch.512bb6651141@nixpkgs.nixlore.dev>
In-Reply-To: <495501@nixpkgs.nixlore.dev>
References: <495501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495501/commits/512bb6651141dd7c35ffb3240686d19fef720bfe
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If using nixos-rebuild-ng inside a shell on Linux, the temp directory
will be very long, and cause `--target-host` commands to fail because
SSH `ControlPath` gets too long.

This removes that, as if any path is longer than 30 bytes, it will
default to use `/tmp` instead.

This also removes the argument to the package.nix, as it is no longer
required.

Ensure parity with the old nixos-rebuild command:
https://github.com/NixOS/nixpkgs/blob/1267bb4920d0fc06ea916734c11b0bf004bbe17e/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L445-L450
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix  |  7 ----
 .../src/nixos_rebuild/tmpdir.py               | 36 +++++++++++++++++--
 2 files changed, 34 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index e08e5cca9c65..136962b1b7a9 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -10,9 +10,6 @@
   runCommand,
   scdoc,
   withShellFiles ? true,
-  # Very long tmp dirs lead to "too long for Unix domain socket"
-  # SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
-  withTmpdir ? if stdenv.hostPlatform.isDarwin then "/tmp" else null,
   # passthru.tests
   nixosTests,
 }:
@@ -68,10 +65,6 @@ python3Packages.buildPythonApplication rec {
 
   pytestFlags = [ "-vv" ];
 
-  makeWrapperArgs = lib.optionals (withTmpdir != null) [
-    "--set TMPDIR ${withTmpdir}"
-  ];
-
   passthru =
     let
       python-with-pkgs = python3.withPackages (
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
index 521af84ce464..9db6e310a4d2 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
@@ -1,6 +1,38 @@
+import logging
 from pathlib import Path
-from tempfile import TemporaryDirectory
+from tempfile import TemporaryDirectory, gettempdir
 from typing import Final
 
-TMPDIR: Final = TemporaryDirectory(prefix="nixos-rebuild.")
+logger: Final = logging.getLogger(__name__)
+
+
+# Very long tmp dirs lead to "too long for Unix domain socket"
+# SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
+# This is also required for Linux, if the user tries to build
+# from inside a shell using `--target-host`, which will cause
+# ssh to fail with "ControlPath too long"
+#
+# The constant is based on a worst case example FQDN, e.g.:
+# `ec2-123-123-123-123.ap-southeast-2.compute.amazonaws.com` (56 bytes).
+# The `ControlPath` can maximum be 108 bytes. Given the prefix
+# that is used for the tempdir, ie. `nixos-rebuild.47i6dz8c` (22 bytes),
+# we have 30 bytes left to work with.
+# This should be fine for the usual temp folders:
+# /tmp/tmp.7hBqN2Fm5H (19)
+# /var/tmp/tmp.7hBqN2Fm5H (23)
+# /run/user/1000/tmp.7hBqN2Fm5H (29)
+def make_tmpdir() -> TemporaryDirectory[str]:
+    tmp = gettempdir()
+    if len(tmp) >= 30:
+        logger.debug(
+            "tempdir '%s' exceeds 30 bytes limit, defaulting to /tmp instead",
+            tmp,
+        )
+
+        return TemporaryDirectory(prefix="nixos-rebuild.", dir="/tmp")
+
+    return TemporaryDirectory(prefix="nixos-rebuild.")
+
+
+TMPDIR: Final = make_tmpdir()
 TMPDIR_PATH: Final = Path(TMPDIR.name)
