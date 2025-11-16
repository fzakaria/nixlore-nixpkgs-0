From: "Benjamin" <gabonnie1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] robloxapid: fix doc build fail by avoiding pkgs in default
Date: Sun, 16 Nov 2025 07:09:15 +0000
Message-ID: <462157.patch.590b6fdca80b@nixpkgs.nixlore.dev>
In-Reply-To: <462157@nixpkgs.nixlore.dev>
References: <462157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462157/commits/590b6fdca80b1e76a09c5978f7e7369902c8f94c
X-GitHub-Login: t7ru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/robloxapid.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/robloxapid.nix b/nixos/modules/services/misc/robloxapid.nix
index 3fd71fe4bde8..34a559ca8e75 100644
--- a/nixos/modules/services/misc/robloxapid.nix
+++ b/nixos/modules/services/misc/robloxapid.nix
@@ -12,13 +12,14 @@ in
     enable = lib.mkEnableOption "RobloxAPID daemon";
     package = lib.mkOption {
       type = lib.types.package;
-      default = pkgs.robloxapid;
+      default = null;
+      defaultText = lib.literalExpression "pkgs.robloxapid";
       description = "RobloxAPID package to run.";
     };
     configFile = lib.mkOption {
       type = lib.types.path;
       default = "/etc/robloxapid/config.json";
-      description = lib.mdDoc ''
+      description = ''
         Path to the `config.json` file for RobloxAPID.
 
         Since this configuration contains secrets (passwords, API keys), it is
