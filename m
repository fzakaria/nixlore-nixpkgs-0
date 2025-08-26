From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.systems: add ppc32 target
Date: Tue, 26 Aug 2025 13:29:57 +0000
Message-ID: <437113.patch.8bc087efb289@nixpkgs.nixlore.dev>
In-Reply-To: <437113@nixpkgs.nixlore.dev>
References: <437113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437113/commits/8bc087efb2891ead504c0809c1949b5773cff709
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix  | 1 +
 lib/systems/examples.nix | 5 +++++
 lib/tests/systems.nix    | 2 ++
 3 files changed, 8 insertions(+)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 90f67b3916fb..4c80300b01c4 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -45,6 +45,7 @@ let
     "mips64-linux"
     "mips64el-linux"
     "mipsel-linux"
+    "powerpc-linux"
     "powerpc64-linux"
     "powerpc64le-linux"
     "riscv32-linux"
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 9686ee8e59ab..9a53dac073ae 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -36,6 +36,11 @@ rec {
     };
   };
 
+  ppc32 = {
+    config = "powerpc-unknown-linux-gnu";
+    rust.rustcTarget = "powerpc-unknown-linux-gnu";
+  };
+
   sheevaplug = {
     config = "armv5tel-unknown-linux-gnueabi";
   }
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 236ee20727e6..3bddf78dea19 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -94,6 +94,7 @@ lib.runTests (
     ];
     testmmix = mseteq mmix [ "mmix-mmixware" ];
     testpower = mseteq power [
+      "powerpc-linux"
       "powerpc-netbsd"
       "powerpc-none"
       "powerpc64-linux"
@@ -174,6 +175,7 @@ lib.runTests (
       "mips64-linux"
       "mips64el-linux"
       "mipsel-linux"
+      "powerpc-linux"
       "powerpc64-linux"
       "powerpc64le-linux"
       "riscv32-linux"
