From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/reframe: unbreak configs option
Date: Fri, 30 Oct 2026 01:10:05 +0000
Message-ID: <580758.patch.f1dc2c449221@nixpkgs.nixlore.dev>
In-Reply-To: <580758@nixpkgs.nixlore.dev>
References: <580758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580758/commits/f1dc2c44922167172ef7720aa22ef6aa32adddb8
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/521128#discussion_r4419489135
and https://github.com/NixOS/nixpkgs/pull/521128#issuecomment-6511674916.
---
 nixos/modules/services/networking/reframe.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/reframe.nix b/nixos/modules/services/networking/reframe.nix
index 7bd9ff892a40..6e92cadfd29a 100644
--- a/nixos/modules/services/networking/reframe.nix
+++ b/nixos/modules/services/networking/reframe.nix
@@ -13,9 +13,11 @@ in
     enable = lib.mkEnableOption "DRM/KMS based remote desktop for Linux that supports Wayland/NVIDIA/headless/login…";
     package = lib.mkPackageOption pkgs "reframe" { };
     configs = lib.mkOption {
-      type = lib.types.submodule {
-        freeformType = settingsFormat.type;
-      };
+      type = lib.types.attrsOf (
+        lib.types.submodule {
+          freeformType = settingsFormat.type;
+        }
+      );
       default = { };
 
       description = "Configurations for ReFrame";
