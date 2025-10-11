From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tuned: fix conditional ppd.conf generation
Date: Sat, 11 Oct 2025 23:17:59 +0000
Message-ID: <451176.patch.5578b396ef8a@nixpkgs.nixlore.dev>
In-Reply-To: <451176@nixpkgs.nixlore.dev>
References: <451176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451176/commits/5578b396ef8a57d10a9e44d26599eadefa78e8fb
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/tuned.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
index 1ce62f6ff011..08dab0e0325d 100644
--- a/nixos/modules/services/hardware/tuned.nix
+++ b/nixos/modules/services/hardware/tuned.nix
@@ -198,11 +198,10 @@ in
             sections = { };
             globalSection = cfg.settings;
           };
-
-          "tuned/ppd.conf".source = lib.mkIf cfg.ppdSupport (
-            ppdSettingsFormat.generate "ppd.conf" cfg.ppdSettings
-          );
         }
+        (lib.mkIf cfg.ppdSupport {
+          "tuned/ppd.conf".source = ppdSettingsFormat.generate "ppd.conf" cfg.ppdSettings;
+        })
 
         (lib.mapAttrs' (
           name: value:
