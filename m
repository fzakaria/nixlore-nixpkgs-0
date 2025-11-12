From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/polkit: reload if rule-file was changed
Date: Wed, 12 Nov 2025 11:21:42 +0000
Message-ID: <460903.patch.7e25c714dcad@nixpkgs.nixlore.dev>
In-Reply-To: <460903@nixpkgs.nixlore.dev>
References: <460903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460903/commits/7e25c714dcade650f786d8d0251ffbacbce2cc1e
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/polkit.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index 5d37cdf65115..27a70c7c4896 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -73,6 +73,9 @@ in
     ];
 
     systemd.services.polkit.restartTriggers = [ config.system.path ];
+    systemd.services.polkit.reloadTriggers = [
+      config.environment.etc."polkit-1/rules.d/10-nixos.rules".source
+    ];
     systemd.services.polkit.stopIfChanged = false;
 
     # The polkit daemon reads action/rule files
