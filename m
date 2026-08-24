From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nushellPlugins.bson: mark broken
Date: Mon, 24 Aug 2026 09:38:27 +0000
Message-ID: <556007.patch.394e94751266@nixpkgs.nixlore.dev>
In-Reply-To: <556007@nixpkgs.nixlore.dev>
References: <556007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556007/commits/394e947512662ae4ddb00c6bf2ce9820551e1be6
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/nu/nushell/plugins/bson/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/bson/package.nix b/pkgs/by-name/nu/nushell/plugins/bson/package.nix
index 2b2b89d144e1..56cae445a7e7 100644
--- a/pkgs/by-name/nu/nushell/plugins/bson/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/bson/package.nix
@@ -3,11 +3,12 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
-  llvmPackages,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_bson";
+  # NOTE: v26.1140.0 does not build: its Cargo.toml requires nu-plugin ^0.114.0
+  # while its Cargo.lock still pins 0.113.1.
   version = "26.1130.0";
 
   src = fetchFromGitHub {
@@ -19,19 +20,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-aGUlItPfrr3Uz/t1XEXBtGM285up3A5Wva1QMKwBrg0=";
 
-  nativeBuildInputs = [
-    llvmPackages.libclang
-  ];
+  nativeBuildInputs = [ rustPlatform.bindgenHook ];
 
-  env.LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+  passthru.updateScript = nix-update-script { };
 
-  passthru.update-script = nix-update-script { };
   meta = {
-    description = " Nushell plugin for BSON (Binary JSON) format `from bson` and `to bson`";
+    description = "Nushell plugin for BSON (Binary JSON) format `from bson` and `to bson`";
     homepage = "https://github.com/Kissaki/nu_plugin_bson";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ philocalyst ];
     mainProgram = "nu_plugin_bson";
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    # "Plugin `bson` is compiled for nushell version 0.113.0, which is not
+    # compatible with version 0.115.1".
+    # Upstream's main branch has already bumped to nu-plugin 0.115.0, so this
+    # should be unbroken by the next release.
+    broken = true;
   };
 })
