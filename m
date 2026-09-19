From: "Vladimir Petrzhikovskii" <hello@0xdeafbeef.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steve: init at 1.5.2
Date: Sat, 19 Sep 2026 15:22:01 +0000
Message-ID: <564960.patch.935ffd1b42e0@nixpkgs.nixlore.dev>
In-Reply-To: <564960@nixpkgs.nixlore.dev>
References: <564960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564960/commits/935ffd1b42e0d350369a00f0824ac4c60ec5182e
X-GitHub-Login: 0xdeafbeef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 nixos/tests/all-tests.nix                    |  1 +
 nixos/tests/steve/default.nix                | 34 +++++++++++++
 nixos/tests/steve/fix-test-path-import.patch | 14 ++++++
 pkgs/by-name/st/steve/package.nix            | 50 ++++++++++++++++++++
 4 files changed, 99 insertions(+)
 create mode 100644 nixos/tests/steve/default.nix
 create mode 100644 nixos/tests/steve/fix-test-path-import.patch
 create mode 100644 pkgs/by-name/st/steve/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4904f531c2e1..54ca912ff555 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1759,6 +1759,7 @@ in
   stash = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./stash.nix { };
   static-web-server = runTest ./web-servers/static-web-server.nix;
   step-ca = handleTestOn [ "x86_64-linux" ] ./step-ca.nix { };
+  steve = runTest ./steve;
   stirling-pdf = runTest ./stirling-pdf.nix;
   stirling-pdf-desktop = runTest ./stirling-pdf-desktop.nix;
   stratis = handleTest ./stratis { };
diff --git a/nixos/tests/steve/default.nix b/nixos/tests/steve/default.nix
new file mode 100644
index 000000000000..601c22eade2c
--- /dev/null
+++ b/nixos/tests/steve/default.nix
@@ -0,0 +1,34 @@
+{ lib, pkgs, ... }:
+let
+  inherit (pkgs) steve;
+  python = pkgs.python3.withPackages (ps: [
+    ps.pytest
+    ps.pytest-timeout
+  ]);
+  testSource = pkgs.applyPatches {
+    name = "steve-${steve.version}-tests";
+    src = steve.src;
+    patches = [ ./fix-test-path-import.patch ];
+  };
+in
+{
+  name = "steve-upstream";
+  meta = {
+    inherit (steve.meta) maintainers;
+  };
+
+  nodes.machine = {
+    boot.kernelModules = [ "cuse" ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("systemd-modules-load.service")
+    machine.succeed("test -c /dev/cuse")
+    print(
+        machine.succeed(
+            "STEVE=${lib.getExe steve} ${lib.getExe python} -m pytest -v -p no:cacheprovider ${testSource}/test",
+            timeout=120,
+        )
+    )
+  '';
+}
diff --git a/nixos/tests/steve/fix-test-path-import.patch b/nixos/tests/steve/fix-test-path-import.patch
new file mode 100644
index 000000000000..4bb22c11ecca
--- /dev/null
+++ b/nixos/tests/steve/fix-test-path-import.patch
@@ -0,0 +1,14 @@
+Backport of upstream test fix:
+https://gitweb.gentoo.org/proj/steve.git/commit/?id=b4459231c5bd66a3edfcf760bf0ae22b4fb84119
+
+diff --git a/test/test_steve.py b/test/test_steve.py
+--- a/test/test_steve.py
++++ b/test/test_steve.py
+@@ -1,6 +1,7 @@
+ import errno
+ import multiprocessing
+ import os
++from pathlib import Path
+ 
+ import pytest
+ 
diff --git a/pkgs/by-name/st/steve/package.nix b/pkgs/by-name/st/steve/package.nix
new file mode 100644
index 000000000000..74462ea2db29
--- /dev/null
+++ b/pkgs/by-name/st/steve/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  meson,
+  ninja,
+  pkg-config,
+  fuse3,
+  libevent,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "steve";
+  version = "1.5.2";
+
+  src = fetchgit {
+    url = "https://anongit.gentoo.org/git/proj/steve.git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a0cmia5DNFVegnH/xnA8hb0NftMV6NsQbdT3CKPHHp8=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    fuse3
+    libevent
+  ];
+
+  # Upstream tests need CUSE and run in the VM test below.
+  doCheck = false;
+
+  passthru.tests.upstream = nixosTests.steve;
+
+  meta = {
+    description = "System-wide GNU Make-compatible jobserver";
+    homepage = "https://gitweb.gentoo.org/proj/steve.git/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers._0xdeafbeef ];
+    mainProgram = "steve";
+  };
+})
