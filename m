From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/swap: detect whether swap is a device
Date: Fri, 26 Jun 2026 02:12:43 +0000
Message-ID: <535450.patch.79ed1b7bd1bc@nixpkgs.nixlore.dev>
In-Reply-To: <535450@nixpkgs.nixlore.dev>
References: <535450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535450/commits/79ed1b7bd1bc1bfae8f96f98e78bd4aeae6360f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe18bb82a1661e768864b377a5ecd9a2bd10dd6b)
---
 nixos/modules/config/swap.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index fa09b61ddec0..334b0c84f67a 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -106,6 +106,11 @@ let
           description = "Path of the device or swap file.";
         };
 
+        isDevice = mkOption {
+          default = lib.substring 0 5 config.device == "/dev/";
+          internal = true;
+        };
+
         label = mkOption {
           example = "swap";
           type = types.str;
