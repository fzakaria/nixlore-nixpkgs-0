From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-bootstrap.stage0-posix: add more platforms
Date: Sun, 23 Aug 2026 07:54:29 +0000
Message-ID: <555663.patch.c1b59d5e62d9@nixpkgs.nixlore.dev>
In-Reply-To: <555663@nixpkgs.nixlore.dev>
References: <555663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555663/commits/c1b59d5e62d9b466f62cfaec655647089bd853c1
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/stage0-posix/hex0.nix   |  1 +
 .../stage0-posix/mescc-tools-boot.nix               | 13 ++++++++++++-
 .../minimal-bootstrap/stage0-posix/platforms.nix    |  3 +++
 3 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
index d6d509851d4d..738989e3686d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
@@ -14,6 +14,7 @@ let
       "AArch64" = "sha256-XTPsoKeI6wTZAF0UwEJPzuHelWOJe//wXg4HYO0dEJo=";
       "AMD64" = "sha256-DCzZduYrix9yOeJoem/Jhz/WDzAss7UWwjZbkXJq6Ms=";
       "x86" = "sha256-DFmSpy4EYoKBSuPQRqtTsUfIUjlg794PnMrEg5stOFY=";
+      "riscv64" = "sha256-BMgaiXD8bnxOTHal4RlmYKItuWUcDIwSrRuPVAnm/BE=";
     }
     .${stage0Arch} or (throw "Unsupported system: ${hostPlatform.system}");
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-boot.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-boot.nix
index 1c4360d67025..853693d0fff4 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-boot.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-boot.nix
@@ -132,8 +132,19 @@ rec {
   # Phase-4 Build cc_arch from M0 #
   ################################
 
+  cc_arch_src =
+    if hostPlatform.isRiscV then
+      # See e.g. https://github.com/oriansj/stage0-posix-riscv64/blob/4688bc66bdfd00efd5964350c9d76bdb90a0f72e/mescc-tools-mini-kaem.kaem#L54
+      run "cc_arch_riscv_c" catm [
+        out
+        "${src}/${stage0Arch}/${m2libcArch}_defs.M1"
+        "${src}/${stage0Arch}/cc_${m2libcArch}.M1"
+      ]
+    else
+      "${src}/${stage0Arch}/cc_${m2libcArch}.M1";
+
   cc_arch-0_hex2 = run "cc_arch-0.hex2" M0 [
-    "${src}/${stage0Arch}/cc_${m2libcArch}.M1"
+    "${cc_arch_src}"
     out
   ];
   cc_arch-1_hex2 = run "cc_arch-1.hex2" catm [
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/platforms.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/platforms.nix
index 15a84ad5d568..c1b016ffb456 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/platforms.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/platforms.nix
@@ -10,6 +10,7 @@ rec {
     "aarch64-linux"
     "i686-linux"
     "x86_64-linux"
+    "riscv64-linux"
   ];
 
   # system arch as used within the stage0 project
@@ -18,6 +19,7 @@ rec {
       "aarch64-linux" = "AArch64";
       "i686-linux" = "x86";
       "x86_64-linux" = "AMD64";
+      "riscv64-linux" = "riscv64";
     }
     .${hostPlatform.system} or (throw "Unsupported system: ${hostPlatform.system}");
 
@@ -33,6 +35,7 @@ rec {
       "aarch64-linux" = "0x00600000";
       "i686-linux" = "0x08048000";
       "x86_64-linux" = "0x00600000";
+      "riscv64-linux" = "0x00600000";
     }
     .${hostPlatform.system} or (throw "Unsupported system: ${hostPlatform.system}");
 }
