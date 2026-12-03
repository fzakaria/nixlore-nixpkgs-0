From: =?utf-8?q?M=C3=A1rton_Boros?= <martonboros@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yggdrasil-jumper: default yggdrasilctl_query_delay to 5s
Date: Thu, 03 Dec 2026 07:04:47 +0000
Message-ID: <596933.patch.a0bb61b728cc@nixpkgs.nixlore.dev>
In-Reply-To: <596933@nixpkgs.nixlore.dev>
References: <596933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596933/commits/a0bb61b728ccc98f0e0bb4d62ea036685736d55e
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (openrouter/deepseek/deepseek-v4.1-flash-1017)
---
 nixos/modules/services/networking/yggdrasil-jumper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/yggdrasil-jumper.nix b/nixos/modules/services/networking/yggdrasil-jumper.nix
index 96d38864875b..36abbc0332b8 100644
--- a/nixos/modules/services/networking/yggdrasil-jumper.nix
+++ b/nixos/modules/services/networking/yggdrasil-jumper.nix
@@ -174,6 +174,7 @@ in
         yggdrasil_listen = mkIf cfg.retrieveListenAddresses (
           filter (a: !hasPrefix "tcp://" a) config.services.yggdrasil.settings.Listen
         );
+        yggdrasilctl_query_delay = lib.mkDefault 5;
       };
 
       systemd.services.yggdrasil-jumper = {
