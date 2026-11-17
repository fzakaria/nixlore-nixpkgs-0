From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF: use minimal QEMU for MS vars enrollment
Date: Tue, 17 Nov 2026 23:14:46 +0000
Message-ID: <589677.patch.4b8791076a69@nixpkgs.nixlore.dev>
In-Reply-To: <589677@nixpkgs.nixlore.dev>
References: <589677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589677/commits/4b8791076a69ba8a06ecf8abaf7a735420d7753d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a minimal QEMU for OVMF's `edk2-vars-generator.py`, which uses QEMU headless.

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/ov/OVMF/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ov/OVMF/package.nix b/pkgs/by-name/ov/OVMF/package.nix
index dc39ab594a1e..c10c6df39e31 100644
--- a/pkgs/by-name/ov/OVMF/package.nix
+++ b/pkgs/by-name/ov/OVMF/package.nix
@@ -11,7 +11,7 @@
   python3,
   python3Packages,
   xorriso,
-  qemu,
+  buildPackages,
   dosfstools,
   mtools,
   fdSize2MB ? false,
@@ -76,6 +76,12 @@ let
 
   inherit (platformSpecific.${cpuName}) msVarsArgs;
 
+  # Vars generation uses a QEMU headless, so minimal should do
+  varsQemu = buildPackages.qemu.override {
+    minimal = true;
+    hostCpuTargets = [ "${stdenv.hostPlatform.qemuArch}-softmmu" ];
+  };
+
   version = lib.getVersion edk2;
 
   OvmfPkKek1AppPrefix = "4e32566d-8e9e-4f52-81d3-5bb9715f9727";
@@ -201,7 +207,7 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     python3
     python3Packages.pexpect
     xorriso
-    qemu
+    varsQemu
     dosfstools
     mtools
   ];
