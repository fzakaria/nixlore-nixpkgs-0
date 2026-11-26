From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_12: 1.12.1 -> 1.12.2
Date: Thu, 26 Nov 2026 03:12:17 +0000
Message-ID: <593411.patch.233564814081@nixpkgs.nixlore.dev>
In-Reply-To: <593411@nixpkgs.nixlore.dev>
References: <593411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593411/commits/233564814081c9fd0232b4aa8992ebd9db3f412c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.12.2
(cherry picked from commit 440b6246ceaf44f57ef12ced0f5a8167b89db2b5)
---
 pkgs/servers/kanidm/1_12.nix    |  6 +++---
 pkgs/servers/kanidm/generic.nix | 17 ++---------------
 2 files changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/servers/kanidm/1_12.nix b/pkgs/servers/kanidm/1_12.nix
index 5880c8bbca55..5a67f25674f5 100644
--- a/pkgs/servers/kanidm/1_12.nix
+++ b/pkgs/servers/kanidm/1_12.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.12.1";
-  hash = "sha256-Yo86V8WXmJV8UyJmtg1AZLjzEqoxSW75f+NiWe73id0=";
-  cargoHash = "sha256-Fwdh2YuwJnJVx1htYcHA3HT03Buoxb1eIV1WCbHmoME=";
+  version = "1.12.2";
+  hash = "sha256-VzK2ucKyZIxuMur3uNvAXgDWYVLqkfbi7VftrDAqD3Y=";
+  cargoHash = "sha256-gd+lUaV7ree5AenpBS5HjkqEEnN7NTFlXLDN82YAl+g=";
 }
diff --git a/pkgs/servers/kanidm/generic.nix b/pkgs/servers/kanidm/generic.nix
index 957720b433bd..622a2f37fe44 100644
--- a/pkgs/servers/kanidm/generic.nix
+++ b/pkgs/servers/kanidm/generic.nix
@@ -12,7 +12,7 @@
   lib,
   formats,
   nixosTests,
-  rustPlatform,
+  rustPackages_1_100,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
@@ -46,7 +46,7 @@ let
     See upgrade guide at https://kanidm.github.io/kanidm/master/server_updates.html
   '';
 in
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanidm" + (lib.optionalString enableSecretProvisioning "-with-secret-provisioning");
   inherit version cargoHash;
 
@@ -91,23 +91,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       // lib.optionalAttrs (lib.versionAtLeast finalAttrs.version "1.9") {
         server_migration_path = "/etc/kanidm/migrations.d";
       };
-      # lower required rust-version in Cargo.toml to allow backporting
-      rustVersion =
-        if lib.versionAtLeast finalAttrs.version "1.11" then
-          {
-            from = "1.96";
-            to = "1.95";
-          }
-        else
-          null;
     in
     ''
       cp ${format profile} libs/profiles/${finalAttrs.env.KANIDM_BUILD_PROFILE}.toml
       substituteInPlace libs/profiles/${finalAttrs.env.KANIDM_BUILD_PROFILE}.toml --replace-fail '@htmx_ui_pkg_path@' "$out/ui/hpkg"
-    ''
-    + lib.optionalString (rustVersion != null) ''
-      substituteInPlace Cargo.toml \
-        --replace-fail 'rust-version = "${rustVersion.from}"' 'rust-version = "${rustVersion.to}"'
     '';
 
   nativeBuildInputs = [
