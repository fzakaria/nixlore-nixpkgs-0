From: "Kajus Naujokaitis" <kajusn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cosmic: don't include cosmic-settings in libcosmicAppHook by default
Date: Mon, 27 Oct 2025 14:25:35 +0000
Message-ID: <456211.patch.88c0deceeebc@nixpkgs.nixlore.dev>
In-Reply-To: <456211@nixpkgs.nixlore.dev>
References: <456211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456211/commits/88c0deceeebc2449174309c73efe926db81ed00a
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-settings/package.nix  | 8 ++------
 pkgs/by-name/li/libcosmicAppHook/package.nix | 2 +-
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
index f256e7066a89..3a452568da32 100644
--- a/pkgs/by-name/co/cosmic-settings/package.nix
+++ b/pkgs/by-name/co/cosmic-settings/package.nix
@@ -20,11 +20,7 @@
   nix-update-script,
   nixosTests,
 }:
-let
-  libcosmicAppHook' = (libcosmicAppHook.__spliced.buildHost or libcosmicAppHook).override {
-    includeSettings = false;
-  };
-in
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-settings";
   version = "1.0.0-beta.3";
@@ -42,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     cmake
     just
-    libcosmicAppHook'
+    libcosmicAppHook
     pkg-config
     rustPlatform.bindgenHook
     util-linux
diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
index f4bc7bd4f34f..a08b0f824131 100644
--- a/pkgs/by-name/li/libcosmicAppHook/package.nix
+++ b/pkgs/by-name/li/libcosmicAppHook/package.nix
@@ -16,7 +16,7 @@
   wayland,
   vulkan-loader,
 
-  includeSettings ? true,
+  includeSettings ? false,
 }:
 
 makeSetupHook {
