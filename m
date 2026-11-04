From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pw-volume: drop
Date: Wed, 04 Nov 2026 10:42:54 +0000
Message-ID: <583137.patch.3f81874004da@nixpkgs.nixlore.dev>
In-Reply-To: <583137@nixpkgs.nixlore.dev>
References: <583137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583137/commits/3f81874004daadd30f920a56baa16076ecce13f1
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pw-volume is archived upstream because it is now redundant with wpctl.

Tracking: #579923
---
 pkgs/by-name/pw/pw-volume/package.nix | 31 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/pw/pw-volume/package.nix

diff --git a/pkgs/by-name/pw/pw-volume/package.nix b/pkgs/by-name/pw/pw-volume/package.nix
deleted file mode 100644
index ac3d3dd94939..000000000000
--- a/pkgs/by-name/pw/pw-volume/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "pw-volume";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "smasher164";
-    repo = "pw-volume";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-r/6AAZKZgPYUGic/Dag7OT5RtH+RKgEkJVWxsO5VGZ0=";
-  };
-
-  cargoHash = "sha256-MQ21pM8aSA/OnxGPVSEVVM6yF0CeX1T0VYN27tqZru8=";
-
-  meta = {
-    description = "Basic interface to PipeWire volume controls";
-    homepage = "https://github.com/smasher164/pw-volume";
-    changelog = "https://github.com/smasher164/pw-volume/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      astro
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "pw-volume";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1416ae981491..2b61e47fb6f8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2288,6 +2288,7 @@ mapAliases {
   purple-slack = throw "'purple-slack' has been renamed to/replaced by 'pidginPackages.purple-slack'"; # Converted to throw 2025-10-27
   purple-vk-plugin = throw "'purple-vk-plugin' has been removed as upstream repository was deleted and no active forks are found."; # Added 2025-09-17
   purple-xmpp-http-upload = throw "'purple-xmpp-http-upload' has been removed because it is no longer maintained upstream."; # Added 2026-09-02
+  pw-volume = throw "'pw-volume' has been removed because it is no longer maintained upstream, pwctl can be used directly."; # Added 2026-11-04
   pyca = throw "'pyca' was removed, because it was hard to maintain and not required by anything"; # Added 2026-07-31
   pyCA = warnAlias "'pyCA' was renamed to 'pyca'" pyca; # Added 2026-02-12
   pylint-exit = throw "'pylint-exit' was removed as it dependent on m2r which was removed."; # Added 2026-05-27
