From: "AIBlizzard" <325964303+AIBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] apollo: reference the Hermes project in the package description
Date: Tue, 08 Sep 2026 13:22:52 +0000
Message-ID: <561261.patch.0b7b22757624@nixpkgs.nixlore.dev>
In-Reply-To: <561261@nixpkgs.nixlore.dev>
References: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261/commits/0b7b227576241895598678e40daf07c0ac3fd58b
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apollo is the nixpkgs name for the Hermes project (MrOz59/Hermes); make
that explicit in meta.description and the services.apollo option
descriptions, since 'hermes' is not a package in nixpkgs yet.

Signed-off-by: AIBlizzard <325964303+AIBlizzard@users.noreply.github.com>
---
 nixos/modules/services/networking/apollo.nix | 2 +-
 pkgs/by-name/ap/apollo/package.nix           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/apollo.nix b/nixos/modules/services/networking/apollo.nix
index 2f89ccacd471..af141399f914 100644
--- a/nixos/modules/services/networking/apollo.nix
+++ b/nixos/modules/services/networking/apollo.nix
@@ -29,7 +29,7 @@ let
 in
 {
   options.services.apollo = with types; {
-    enable = mkEnableOption "Apollo, a self-hosted game stream host for Moonlight / Artemis / Hestia clients";
+    enable = mkEnableOption "Apollo (the Hermes project), a self-hosted game stream host for Moonlight / Artemis / Hestia clients";
     package = mkPackageOption pkgs "apollo" { };
     virtualDisplayBackend = mkOption {
       type = enum [
diff --git a/pkgs/by-name/ap/apollo/package.nix b/pkgs/by-name/ap/apollo/package.nix
index e413682afb55..6ad1ed25e58d 100644
--- a/pkgs/by-name/ap/apollo/package.nix
+++ b/pkgs/by-name/ap/apollo/package.nix
@@ -227,7 +227,7 @@ stdenv'.mkDerivation (finalAttrs: {
   };
 
   meta = with lib; {
-    description = "Apollo — self-hosted game stream host for Moonlight / Artemis / Hestia clients (Sunshine-derived, low-latency KMS capture)";
+    description = "Apollo — self-hosted game stream host for Moonlight / Artemis / Hestia clients (the Hermes project, a maintained fork of Sunshine with low-latency KMS capture)";
     homepage = "https://github.com/MrOz59/Hermes";
     license = licenses.gpl3Only;
     platforms = [
