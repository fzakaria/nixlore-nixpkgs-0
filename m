From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/activation: DefaultDependencies=false for user's nixos-activation.service
Date: Sat, 16 May 2026 21:11:26 +0000
Message-ID: <521094.patch.092a05d615bf@nixpkgs.nixlore.dev>
In-Reply-To: <521094@nixpkgs.nixlore.dev>
References: <521094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521094/commits/092a05d615bf10d68c5e4ec8965a04dde9ac5147
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise this is being restarted twice, once by stc-ng and another time since
stc-ng now also handles user units[1].

[1] 2ff37e40e07672518f0e13c6be3ff0c0a74ea736
---
 nixos/modules/system/activation/activation-script.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 8fd274276a61..aa4d96181af4 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -322,6 +322,7 @@ in
         description = "Run user-specific NixOS activation";
         script = config.system.userActivationScripts.script;
         unitConfig.ConditionUser = "!@system";
+        unitConfig.DefaultDependencies = false;
         serviceConfig.Type = "oneshot";
         wantedBy = [ "default.target" ];
       };
