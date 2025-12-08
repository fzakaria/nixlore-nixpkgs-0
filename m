From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages_latest.xpadneo: fix build
Date: Mon, 08 Dec 2025 14:09:32 +0000
Message-ID: <468995.patch.416475fb3716@nixpkgs.nixlore.dev>
In-Reply-To: <468995@nixpkgs.nixlore.dev>
References: <468995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468995/commits/416475fb3716f51af5c4377118c055be5ad2d056
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff1567f01ef1a41d2a558571d9eac83d7c99f7fb)
---
 pkgs/os-specific/linux/xpadneo/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/xpadneo/default.nix b/pkgs/os-specific/linux/xpadneo/default.nix
index 70f1ef00cad7..b0d7f2526533 100644
--- a/pkgs/os-specific/linux/xpadneo/default.nix
+++ b/pkgs/os-specific/linux/xpadneo/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   kernel,
   kernelModuleMakeFlags,
   bluez,
@@ -20,6 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-evmjQrQPHe8F+6w12bnUv6P4QKGkm63cmP1HEv6equw=";
   };
 
+  patches = [
+    # Remove deprecated ida_simple_xx() usage
+    (fetchpatch {
+      url = "https://github.com/orderedstereographic/xpadneo/commit/233e1768fff838b70b9e942c4a5eee60e57c54d4.patch";
+      hash = "sha256-HL+SdL9kv3gBOdtsSyh49fwYgMCTyNkrFrT+Ig0ns7E=";
+      stripLen = 2;
+    })
+  ];
+
   setSourceRoot = ''
     export sourceRoot=$(pwd)/${finalAttrs.src.name}/hid-xpadneo/src
   '';
