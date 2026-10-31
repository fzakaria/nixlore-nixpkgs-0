From: "Krishnan Shankar" <krishnans2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: fix build failure in qatlib and qatzip
Date: Sat, 31 Oct 2026 09:37:25 +0000
Message-ID: <581319.patch.5bd3df7e6cef@nixpkgs.nixlore.dev>
In-Reply-To: <581319@nixpkgs.nixlore.dev>
References: <581319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581319/commits/5bd3df7e6cef3119d855ab916195a80f0f571ab7
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces a temporary vendored patch until the fix is released upstream.

Resolves #576414.
---
 .../patches/0003-qat-autogen-shebangs.patch   | 39 +++++++++++++++++++
 pkgs/by-name/ce/ceph/src.nix                  |  5 +++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ce/ceph/patches/0003-qat-autogen-shebangs.patch

diff --git a/pkgs/by-name/ce/ceph/patches/0003-qat-autogen-shebangs.patch b/pkgs/by-name/ce/ceph/patches/0003-qat-autogen-shebangs.patch
new file mode 100644
index 000000000000..b4d728d6a79a
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/patches/0003-qat-autogen-shebangs.patch
@@ -0,0 +1,39 @@
+Subject: [PATCH] qatlib, qatzip: move autogen.sh shebangs to the first line
+
+Both bundled autogen.sh scripts have their shebang below the license
+header, causing an exec format error when CMake executes them directly.
+Move the shebangs to the first line, which also allows patchShebangs to
+rewrite the interpreter paths.
+
+Upstream fixes:
+https://github.com/intel/qatlib/pull/130
+https://github.com/intel/QATzip/issues/143
+
+diff --git a/src/qatlib/autogen.sh b/src/qatlib/autogen.sh
+--- a/src/qatlib/autogen.sh
++++ b/src/qatlib/autogen.sh
+@@ -1,3 +1,4 @@
++#!/bin/sh
+ #################################################################
+ #
+ #   BSD LICENSE
+@@ -34,5 +35,4 @@
+ #
+ #################################################################
+-#!/bin/sh
+ 
+ autoreconf -if
+diff --git a/src/qatzip/autogen.sh b/src/qatzip/autogen.sh
+--- a/src/qatzip/autogen.sh
++++ b/src/qatzip/autogen.sh
+@@ -1,3 +1,4 @@
++#!/bin/sh
+ ################################################################
+ #   BSD LICENSE
+ #
+@@ -32,5 +33,4 @@
+ #
+ ################################################################
+-#!/bin/sh
+ mkdir -p m4
+ autoreconf -vif
diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
index b6e9c5f419e1..7cbf6e3f1188 100644
--- a/pkgs/by-name/ce/ceph/src.nix
+++ b/pkgs/by-name/ce/ceph/src.nix
@@ -31,6 +31,11 @@ applyPatches (final: {
     # fixes issues when python3 is not on the PATH
     # See: https://github.com/ceph/ceph/pull/67904
     ./patches/0001-mgr-python-interpreter.patch
+    # fixes exec format errors when configuring the bundled QAT libraries
+    # See: https://github.com/NixOS/nixpkgs/issues/576414
+    #      https://github.com/intel/qatlib/pull/130
+    #      https://github.com/intel/QATzip/issues/143
+    ./patches/0003-qat-autogen-shebangs.patch
     # fixes compilation on the gcc version present in nixos-unstable
     # See: https://github.com/ceph/ceph/pull/67081
     (fetchpatch2 {
