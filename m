From: "Lin Yinfeng" <lin.yinfeng@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/angrr: add new options and add back the period option
Date: Mon, 27 Apr 2026 09:48:00 +0000
Message-ID: <513962.patch.b00fd7e64f3c@nixpkgs.nixlore.dev>
In-Reply-To: <513962@nixpkgs.nixlore.dev>
References: <513962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513962/commits/b00fd7e64f3cc412f946d76cc25d2f47f4b517dc
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/angrr.nix | 84 ++++++++++++++++++++++++++-
 1 file changed, 83 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/angrr.nix b/nixos/modules/services/misc/angrr.nix
index 92e371efdf2d..55e0687eef2e 100644
--- a/nixos/modules/services/misc/angrr.nix
+++ b/nixos/modules/services/misc/angrr.nix
@@ -27,6 +27,16 @@ let
         keep-latest-n = 5;
         keep-booted-system = true;
         keep-current-system = true;
+        keep-n-per-bucket = [
+          {
+            bucket-window = "1 day";
+            bucket-amount = 7;
+          }
+          {
+            bucket-window = "1 week";
+            bucket-amount = 4;
+          }
+        ];
       };
       user = {
         enable = false;
@@ -198,6 +208,13 @@ let
           Whether to keep the last booted system generation. Only useful for system profiles.
         '';
       };
+      keep-n-per-bucket = lib.mkOption {
+        type = with lib.types; listOf (submodule keepNPerBucketOptions);
+        default = [ ];
+        description = ''
+          Specify a list of rules having n, bucket-window, and bucket-amount attributes.
+        '';
+      };
     };
   };
   filterOptions = {
@@ -218,6 +235,31 @@ let
       };
     };
   };
+  keepNPerBucketOptions = {
+    freeformType = toml.type;
+    options = {
+      n = lib.mkOption {
+        type = lib.types.int;
+        default = 1;
+        description = ''
+          Retain n generations every bucket-window duration for bucket-amount buckets.
+        '';
+      };
+      bucket-window = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          The duration of the bucket window.
+        '';
+      };
+      bucket-amount = lib.mkOption {
+        type = lib.types.int;
+        default = 1;
+        description = ''
+          The number of buckets to keep.
+        '';
+      };
+    };
+  };
 
   # toml.generate does not support null values, we need to filter them out first
   filteredSettings = lib.filterAttrsRecursive (name: value: value != null) cfg.settings;
@@ -236,7 +278,6 @@ in
 {
   meta.maintainers = pkgs.angrr.meta.maintainers;
   imports = [
-    (lib.mkRemovedOptionModule [ "services" "angrr" "period" ] configFileMigrationMsg)
     (lib.mkRemovedOptionModule [ "services" "angrr" "removeRoot" ] configFileMigrationMsg)
     (lib.mkRemovedOptionModule [ "services" "angrr" "ownedOnly" ] configFileMigrationMsg)
   ];
@@ -267,6 +308,15 @@ in
           Extra command-line arguments pass to angrr.
         '';
       };
+      period = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          If set, it configures {option}`services.angrr.settings` to a preset that
+          monitor .direnv, results, system, and user profiles,
+          retaining GC roots that are younger than the specified period.
+        '';
+      };
       settings = lib.mkOption {
         type = lib.types.submodule settingsOptions;
         example = exampleSettings;
@@ -372,6 +422,38 @@ in
           _angrr_auto_use "$@"
         '';
       })
+
+      # When period is set, configure a preset retention policy
+      # Users can still override settings via services.angrr.settings
+      (lib.mkIf (cfg.period != null) {
+        services.angrr.settings = {
+          temporary-root-policies = {
+            direnv = {
+              path-regex = "/\\.direnv/";
+              period = cfg.period;
+            };
+            result = {
+              path-regex = "/result[^/]*$";
+              period = cfg.period;
+            };
+          };
+          profile-policies = {
+            system = {
+              profile-paths = [ "/nix/var/nix/profiles/system" ];
+              keep-since = cfg.period;
+              keep-booted-system = true;
+              keep-current-system = true;
+            };
+            user = {
+              profile-paths = [
+                "~/.local/state/nix/profiles/profile"
+                "/nix/var/nix/profiles/per-user/root/profile"
+              ];
+              keep-since = cfg.period;
+            };
+          };
+        };
+      })
     ]
   );
 }
