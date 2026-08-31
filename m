From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: Add `useDefaultCache` to opt-out of cache.nixos.org
Date: Mon, 31 Aug 2026 20:20:39 +0000
Message-ID: <558529.patch.d6d20f41b3bb@nixpkgs.nixlore.dev>
In-Reply-To: <558529@nixpkgs.nixlore.dev>
References: <558529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558529/commits/d6d20f41b3bb58cae1327dd6c94af56bf2f27e9e
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index 671d0f7865e1..19406597765a 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -208,6 +208,12 @@ in
         '';
       };
 
+      useDefaultCache = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to add cache.nixos.org to `substituters` and `trusted-public-keys`.";
+      };
+
       settings = mkOption {
         type = types.submodule {
           freeformType = semanticConfType;
@@ -429,9 +435,11 @@ in
 
     environment.etc."nix/nix.conf".source = nixConf;
     nix.settings = {
-      trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
+      trusted-public-keys = mkIf cfg.useDefaultCache [
+        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
+      ];
       trusted-users = [ "root" ];
-      substituters = mkAfter [ "https://cache.nixos.org/" ];
+      substituters = mkIf cfg.useDefaultCache (mkAfter [ "https://cache.nixos.org/" ]);
       system-features = defaultSystemFeatures;
     };
 
