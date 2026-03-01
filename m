From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 94/94] nixos-rebuild-ng: default temp directory to /tmp if too long
Date: Sun, 01 Mar 2026 11:34:38 +0000
Message-ID: <495495.patch.056c9c21a0cd@nixpkgs.nixlore.dev>
In-Reply-To: <495495@nixpkgs.nixlore.dev>
References: <495495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495495/commits/056c9c21a0cd50be8c2094017c990ee809dfed8d
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If using nixos-rebuild-ng inside a shell on Linux, the temp directory
will be very long, and cause `--target-host` commands to fail because
SSH `ControlPath` gets too long.

This removes that, as if any path is longer than 60 bytes, it will
default to use `/tmp` instead.

This also removes the argument to the package.nix, as it is no longer
required.

Ensure parity with the old nixos-rebuild command:
https://github.com/NixOS/nixpkgs/blob/1267bb4920d0fc06ea916734c11b0bf004bbe17e/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L445-L450
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix     |  7 -------
 .../nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py | 16 +++++++++++++++-
 2 files changed, 15 insertions(+), 8 deletions(-)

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
index 521af84ce464..9de393f97ac6 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
@@ -2,5 +2,19 @@ from pathlib import Path
 from tempfile import TemporaryDirectory
 from typing import Final
 
-TMPDIR: Final = TemporaryDirectory(prefix="nixos-rebuild.")
+
+# Very long tmp dirs lead to "too long for Unix domain socket"
+# SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
+# This is also required for Linux, if the user tries to build
+# from inside a shell using `--target-host`, which will cause
+# ssh to fail with "ControlPath too long"
+def make_tmpdir() -> TemporaryDirectory[str]:
+    tmp = TemporaryDirectory(prefix="nixos-rebuild.")
+    if len(tmp.name) >= 60:
+        tmp.cleanup()
+        return TemporaryDirectory(prefix="nixos-rebuild.", dir="/tmp")
+    return tmp
+
+
+TMPDIR: Final = make_tmpdir()
 TMPDIR_PATH: Final = Path(TMPDIR.name)
