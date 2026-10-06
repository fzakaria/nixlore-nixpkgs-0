From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sessiond-uaccess: 0.1.0 -> 0.1.1
Date: Tue, 06 Oct 2026 00:52:26 +0000
Message-ID: <570689.patch.f1d415b12729@nixpkgs.nixlore.dev>
In-Reply-To: <570689@nixpkgs.nixlore.dev>
References: <570689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570689/commits/f1d415b127292e9fb132c0b75cc9d6eb257b95a8
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessiond-uaccess/package.nix | 36 ++++++++++++--------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/se/sessiond-uaccess/package.nix b/pkgs/by-name/se/sessiond-uaccess/package.nix
index 40892ba11741..33494f72a8a7 100644
--- a/pkgs/by-name/se/sessiond-uaccess/package.nix
+++ b/pkgs/by-name/se/sessiond-uaccess/package.nix
@@ -1,24 +1,31 @@
 {
   lib,
-  acl,
-  udev,
-  fetchgit,
-  pkg-config,
+  fetchFromTangled,
   rustPlatform,
+  pkg-config,
+  udev,
+  acl,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
   pname = "sessiond-uaccess";
-  version = "0.1.0";
-
-  cargoHash = "sha256-fdsMnG8a6+6ZCeE16vRkpX4BtJsbngvw4QTB3CNnMIM=";
+  version = "0.1.1";
 
-  src = fetchgit {
-    url = "https://tangled.org/did:plc:dkc53ch7wt7gilra4irpdqol";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ZOXS4ZUrIKLmnXpqZ9trmR0of8daqbRSkHFKdEl+Rwg=";
+  src = fetchFromTangled {
+    did = "did:plc:vj3bxta3i3cp26nn46yideoh";
+    tag = "${finalAttrs.pname}-v${finalAttrs.version}";
+    hash = "sha256-X2ePs10hjZNOcHAJuN4J5KeBQaW24E2jMRq0biNdY3E=";
   };
 
+  cargoHash = "sha256-+ENVyHs4UFsN62rkIau1aXC2RmF3Mqtj6XWeR55rR8w=";
+
+  cargoBuildFlags = [
+    "--locked"
+    "-p"
+    "sessiond-uaccess"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
   nativeBuildInputs = [
     pkg-config
   ];
@@ -29,15 +36,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    install -d $out/share/sessiond-uaccess
-    cp -r ${finalAttrs.src}/rules $out/share/sessiond-uaccess/
+    install -Dm644 -t $out/share/sessiond-uaccess/rules sessiond-uaccess/rules/*.lua
   '';
 
   meta = {
     description = "Dynamic device access manager";
-    homepage = "https://tangled.org/r0chd.pl/sessiond-uaccess";
+    homepage = "https://tangled.org/r0chd.pl/sessiond";
     license = lib.licenses.gpl3Only;
-    maintainers = builtins.attrValues { inherit (lib.maintainers) r0chd; };
+    maintainers = [ lib.maintainers.r0chd ];
     platforms = lib.platforms.linux;
     mainProgram = "sessiond-uaccess";
   };
