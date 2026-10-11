From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uv-build: fix loongarch64-linux build
Date: Sun, 11 Oct 2026 21:36:38 +0000
Message-ID: <572976.patch.fd63e6b4c00d@nixpkgs.nixlore.dev>
In-Reply-To: <572976@nixpkgs.nixlore.dev>
References: <572976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572976/commits/fd63e6b4c00d580f1a3cf062db9fb0d645284c86
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uv-build/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/uv-build/default.nix b/pkgs/development/python-modules/uv-build/default.nix
index 86737b9dcef1..ef304a61afe8 100644
--- a/pkgs/development/python-modules/uv-build/default.nix
+++ b/pkgs/development/python-modules/uv-build/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
   pkgs,
+  stdenv,
   fetchFromGitHub,
+  fetchurl,
   buildPythonPackage,
   rustPlatform,
   callPackage,
@@ -19,6 +21,16 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-tKdqciPQnteeTqkXtWY8mliWUDv5gMdU8x0UPadQZlQ=";
   };
 
+  # Add the missing FIEMAP ioctl constants for loongarch64
+  # https://github.com/sunfishcode/linux-raw-sys/pull/195
+  patches = lib.optionals stdenv.hostPlatform.isLoongArch64 [
+    (fetchurl {
+      name = "loongarch64-fiemap.patch";
+      url = "https://github.com/lcpu-club/loongarch-packages/raw/28165d5d4f00d1dfb6194c7d4f1f37e9c2ba56b2/uv/loongarch64-fiemap.patch";
+      hash = "sha256-owRf+JtH/4GKsUFB2UwKCvXhLUZJ3vI2Zeywhz4tgbE=";
+    })
+  ];
+
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
