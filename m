From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreqos: fix build on aarch64-linux
Date: Sun, 15 Nov 2026 20:04:34 +0000
Message-ID: <588722.patch.9082d4965526@nixpkgs.nixlore.dev>
In-Reply-To: <588722@nixpkgs.nixlore.dev>
References: <588722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588722/commits/9082d4965526be7f6241b50aff74137333733a73
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash high)
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/all-tests.nix            |  2 +-
 pkgs/by-name/li/libreqos/package.nix | 13 ++++++++++++-
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8bd5c75b63f1..b009f59ed50d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1032,7 +1032,7 @@ in
   libinput = runTest ./libinput.nix;
   librechat = runTest ./librechat.nix;
   librenms = runTest ./librenms.nix;
-  libreqos = runTestOn [ "x86_64-linux" ] ./libreqos.nix;
+  libreqos = runTest ./libreqos.nix;
   libresprite = runTest ./libresprite.nix;
   libreswan = runTest ./libreswan.nix;
   libreswan-nat = runTest ./libreswan-nat.nix;
diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
index f0e4adbb7d7c..1d359dfa54d5 100644
--- a/pkgs/by-name/li/libreqos/package.nix
+++ b/pkgs/by-name/li/libreqos/package.nix
@@ -100,6 +100,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # link system libbpf
     substituteInPlace lqos_sys/Cargo.toml \
       --replace-fail 'libbpf-sys = "1"' 'libbpf-sys = { version = "1", default-features = false }'
+
+    substituteInPlace lqos_sys/src/bpf/lqos_kern.c \
+      --replace-fail '#ifndef __TARGET_ARCH_x86' '#if !defined(__TARGET_ARCH_x86) && !defined(__TARGET_ARCH_arm64)'
+
+    substituteInPlace lqos_sys/build.rs \
+      --replace-fail '"-target",' '"-D__TARGET_ARCH_${
+        if stdenv.hostPlatform.isAarch64 then "arm64" else "x86"
+      }", "-target",'
   '';
 
   # upstream pins an exact esbuild version and download on mismatch
@@ -184,6 +192,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = [ lib.maintainers.stepbrobd ];
     teams = [ lib.teams.ngi ];
     mainProgram = "lqosd";
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
   };
 })
