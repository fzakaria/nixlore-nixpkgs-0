From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/reframe: start configured reframe-server@ instances automatically
Date: Fri, 08 May 2026 00:42:03 +0000
Message-ID: <517874.patch.283964a390e7@nixpkgs.nixlore.dev>
In-Reply-To: <517874@nixpkgs.nixlore.dev>
References: <517874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517874/commits/283964a390e700769ebfc48e2846881c6d993ae2
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi:gpt-5.3-codex
---
 nixos/modules/services/networking/reframe.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/networking/reframe.nix b/nixos/modules/services/networking/reframe.nix
index 126cc24f4dae..81e1f4ab1e16 100644
--- a/nixos/modules/services/networking/reframe.nix
+++ b/nixos/modules/services/networking/reframe.nix
@@ -182,6 +182,12 @@ in
         source = iniFmt.generate "${name}.conf" value;
       }
     ) cfg.configs;
+    systemd.services = lib.mapAttrs' (
+      name: _:
+      lib.nameValuePair "reframe-server@${name}" {
+        wantedBy = [ "multi-user.target" ];
+      }
+    ) cfg.configs;
   };
 
   meta.maintainers = with lib.maintainers; [
