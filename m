From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iodine: 0.8.0 -> 0.9.1
Date: Mon, 07 Dec 2026 21:50:35 +0000
Message-ID: <598955.patch.2b0fbdf0c2c6@nixpkgs.nixlore.dev>
In-Reply-To: <598955@nixpkgs.nixlore.dev>
References: <598955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598955/commits/2b0fbdf0c2c684d58bec9a0c93814bdb48c1e6be
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved to the meson build system and no longer runs ifconfig
and route, so net-tools is not needed anymore.

Assisted-by: Claude Code
---
 pkgs/by-name/io/iodine/package.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/io/iodine/package.nix b/pkgs/by-name/io/iodine/package.nix
index 621dd7cb0006..dc86b6707cb5 100644
--- a/pkgs/by-name/io/iodine/package.nix
+++ b/pkgs/by-name/io/iodine/package.nix
@@ -2,27 +2,39 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
   zlib,
-  net-tools,
   nixosTests,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iodine";
-  version = "0.8.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "yarrick";
     repo = "iodine";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-0vDl/F/57puugrEdOtdlpNPMF9ugO7TP3KLWo/7bP2k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vXxQqXr2qgU6eQeYjByrpG0H925yZoMfrOklqYKprXo=";
   };
 
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
   buildInputs = [ zlib ];
 
-  env.NIX_CFLAGS_COMPILE = ''-DIFCONFIGPATH="${net-tools}/bin/" -DROUTEPATH="${net-tools}/bin/"'';
+  # selinux, systemd and libcap-ng are optional
+  mesonAutoFeatures = "auto";
 
-  installFlags = [ "prefix=\${out}" ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
 
   passthru.tests = {
     inherit (nixosTests) iodine;
@@ -31,8 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://code.kryo.se/iodine/";
     description = "Tool to tunnel IPv4 data through a DNS server";
+    changelog = "https://github.com/yarrick/iodine/blob/${finalAttrs.src.tag}/CHANGELOG";
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
+    mainProgram = "iodine";
     maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
