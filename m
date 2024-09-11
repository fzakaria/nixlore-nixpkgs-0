From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] qubes-core-admin: add meta
Date: Wed, 11 Sep 2024 15:55:55 +0000
Message-ID: <341215.patch.030f9f903e31@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/030f9f903e31ffb6f186caedc989134c25641a8f
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qubes-core-admin/default.nix              | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/qubes-core-admin/default.nix b/pkgs/development/python-modules/qubes-core-admin/default.nix
index b9c102aa29a8..bb105c415548 100644
--- a/pkgs/development/python-modules/qubes-core-admin/default.nix
+++ b/pkgs/development/python-modules/qubes-core-admin/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
   lxml,
@@ -10,11 +11,8 @@
   qubes-core-admin-client,
   qubes-core-libvirt,
   pyinotify,
-  toPythonModule,
   killall,
-  writeScript,
   coreutils,
-  gawk,
   pkgs,
   patsh,
   bash,
@@ -25,19 +23,16 @@
   distutils,
   setuptools,
   fetchpatch,
-
   qubes-vmm-xen,
   qubes-vmm-pyxen,
   qubes-core-qubesdb-client ? pkgs.qubes-core-qubesdb,
   qubes-core-qubesdb-daemon ? pkgs.qubes-core-qubesdb.daemon,
-
   # Uses entrypoints to provide usb device type extension.
   # It may make sense to pass it to systemd service PYTHONPATH?
   qubes-app-linux-usb-proxy,
 }:
-
 let
-  inherit (pkgs) hwdata findutils;
+  inherit (pkgs) hwdata;
 
   # Original qubes.GetDate RPC uses qubes-core-admin-client package api, and
   # we want to avoid circular dependency here.
@@ -140,7 +135,7 @@ buildPythonPackage {
     coreutils
   ];
 
-  buildFlags = ["all"];
+  buildFlags = [ "all" ];
 
   dontUsePypaInstall = true;
   postInstall = ''
@@ -166,5 +161,19 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "qubes" ];
 
-  outputs = ["out" "man"];
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  meta = {
+    description = "Qubes dom0 daemon & RPC";
+    homepage = "https://qubes-os.org";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      lach
+      sigmasquadron
+    ];
+    platforms = lib.platforms.linux;
+  };
 }
