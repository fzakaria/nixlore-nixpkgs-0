From: "MythbladeStudios" <201421987+MythbladeStudios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora-launcher-unwrapped: 5.5.2 -> 5.6.0
Date: Wed, 16 Sep 2026 02:52:58 +0000
Message-ID: <563753.patch.62a955ab1832@nixpkgs.nixlore.dev>
In-Reply-To: <563753@nixpkgs.nixlore.dev>
References: <563753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563753/commits/62a955ab1832d9f4118e43380e04853d6c8f5416
X-GitHub-Login: MythbladeStudios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- added `udev` to buildInputs, as pandora launcher now requires libudev (via libudev-sys) at build time.
- also included `meta.changelog` to both the unwrapped package and the wrapper.
---
 pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix | 7 +++++--
 pkgs/by-name/pa/pandora-launcher/package.nix           | 1 +
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index 7f939141e6ea..7a55fa624702 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -16,6 +16,7 @@
   libxcb,
   libxkbcommon,
   openssl,
+  udev,
   vulkan-loader,
   wayland,
 
@@ -29,7 +30,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pandora-launcher-unwrapped";
-  version = "5.5.2";
+  version = "5.6.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -38,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Moulberry";
     repo = "PandoraLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mn+ZYSIJajc6gzYSdZUvDrfDouXJWlbSeO7nfjKN4sY=";
+    hash = "sha256-f6DYLWcLa55eh4HbrBYRTPFpqlDOZgjUjsqyrGfuDyQ=";
   };
 
   # Currently the client id is hardcoded and must be patched like this.
@@ -68,6 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libseccomp
     libxcb
     libxkbcommon
+    udev
     wayland
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -132,6 +134,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Minecraft launcher that balances ease-of-use with powerful instance management features";
     homepage = "https://github.com/Moulberry/PandoraLauncher";
+    changelog = "https://github.com/Moulberry/PandoraLauncher/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       dtomvan
diff --git a/pkgs/by-name/pa/pandora-launcher/package.nix b/pkgs/by-name/pa/pandora-launcher/package.nix
index a8c218d72033..a762bc581b74 100644
--- a/pkgs/by-name/pa/pandora-launcher/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher/package.nix
@@ -134,6 +134,7 @@ symlinkJoin {
     inherit (pandora-launcher'.meta)
       description
       homepage
+      changelog
       license
       maintainers
       mainProgram
