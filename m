From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems: add xtensa support
Date: Sun, 12 Apr 2026 06:32:07 +0000
Message-ID: <509186.patch.60d962da2f55@nixpkgs.nixlore.dev>
In-Reply-To: <509186@nixpkgs.nixlore.dev>
References: <509186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509186/commits/60d962da2f55d9046aff52d7550f9f4a44a199db
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Theo Paris <theo@theoparis.com>
Change-Id: I0739881ad31d36803e3fe90a6bf0e1426a6a6964
---
 lib/systems/doubles.nix  | 1 +
 lib/systems/examples.nix | 5 +++++
 lib/systems/parse.nix    | 9 +++++++++
 3 files changed, 15 insertions(+)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 10d72f0f6c10..29f9e4b0ca8f 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -72,6 +72,7 @@ let
     "x86_64-netbsd"
 
     # none
+    "xtensa-none"
     "aarch64_be-none"
     "aarch64-none"
     "arm-none"
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 274d6a1af729..e718865dc654 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -179,6 +179,11 @@ rec {
     libc = "newlib";
   };
 
+  esp32-embedded = {
+    config = "xtensa-esp32-none-elf";
+    libc = "picolibc";
+  };
+
   riscv32-embedded = {
     config = "riscv32-none-elf";
     libc = "newlib";
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 93f33dd53613..a694ee6e291d 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -209,6 +209,13 @@ rec {
         arch = "armv8-a";
       };
 
+      xtensa = {
+        bits = 32;
+        significantByte = littleEndian;
+        family = "xtensa";
+        arch = "xtensa";
+      };
+
       i386 = {
         bits = 32;
         significantByte = littleEndian;
@@ -509,6 +516,8 @@ rec {
     # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
     w64 = { };
 
+    esp32 = { };
+
     none = { };
     unknown = { };
   };
