From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-test-driver: add enableQemu option
Date: Fri, 22 May 2026 03:51:58 +0000
Message-ID: <522904.patch.677f5ab8517b@nixpkgs.nixlore.dev>
In-Reply-To: <522904@nixpkgs.nixlore.dev>
References: <522904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522904/commits/677f5ab8517bbce37bdc514b6818f409b76ef89d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qemu isn't needed for tests that use only nspawn containers
---
 nixos/lib/test-driver/default.nix | 5 ++++-
 nixos/lib/testing/driver.nix      | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 77638397d11c..acc730852189 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -29,6 +29,7 @@
 
   enableNspawn ? false,
   enableOCR ? false,
+  enableQemu ? false,
   extraPythonPackages ? (_: [ ]),
 }:
 
@@ -56,7 +57,6 @@ buildPythonApplication {
   propagatedBuildInputs = [
     coreutils
     netpbm
-    qemu_pkg
     socat
     util-linux
     vde2
@@ -70,6 +70,9 @@ buildPythonApplication {
   ++ lib.optionals enableOCR [
     imagemagick_light
     tesseract4
+  ]
+  ++ lib.optionals enableQemu [
+    qemu_pkg
   ];
 
   # containers test requires extra nix features that are not available in ofborg.
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index 69392eb052af..d0bad9100ba7 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -17,6 +17,7 @@ let
     inherit (config) enableOCR extraPythonPackages;
     qemu_pkg = config.qemu.package;
     enableNspawn = config.containers != { };
+    enableQemu = config.nodes != { };
   };
 
   typeHints =
