From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/53] openbangla-keyboard: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:38:01 +0000
Message-ID: <598188.patch.f89a10993651@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/f89a109936513053709edc20e895bfcf6f7e9a9e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not ship a Cargo.lock, so the vendored one has to be
regenerated on every update. nix-update can only do that for
importCargoLock, so switch from fetchCargoVendor to it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/op/openbangla-keyboard/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openbangla-keyboard/package.nix b/pkgs/by-name/op/openbangla-keyboard/package.nix
index 7830bab1fe4c..4ea8d043e0b9 100644
--- a/pkgs/by-name/op/openbangla-keyboard/package.nix
+++ b/pkgs/by-name/op/openbangla-keyboard/package.nix
@@ -13,6 +13,7 @@
   zstd,
   withFcitx5Support ? false,
   withIbusSupport ? true,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,10 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
       zstd
     ];
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src cargoRoot postPatch;
-    hash = "sha256-UrS12fcXIIT3xhl/nyegwROBMCIepi6n07CS5CEA2BY=";
-  };
+  # Upstream does not ship a Cargo.lock for riti
+  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
 
   cmakeFlags =
     lib.optionals withFcitx5Support [
@@ -73,6 +72,15 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${./Cargo.lock} ${finalAttrs.cargoRoot}/Cargo.lock
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--generate-lockfile"
+      "--lockfile-metadata-path"
+      "src/engine/riti"
+    ];
+  };
+
   meta = {
     isIbusEngine = withIbusSupport;
     description = "OpenSource, Unicode compliant Bengali Input Method";
