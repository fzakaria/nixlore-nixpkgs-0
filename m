From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soju: allow reloading service
Date: Wed, 29 Oct 2025 11:33:06 +0000
Message-ID: <456705.patch.3c632d7706f4@nixpkgs.nixlore.dev>
In-Reply-To: <456705@nixpkgs.nixlore.dev>
References: <456705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456705/commits/3c632d7706f4ecf77d9350b615e5fef8556d527f
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/soju.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
index 8b4a818cfe21..b10cf91ecb83 100644
--- a/nixos/modules/services/networking/soju.nix
+++ b/nixos/modules/services/networking/soju.nix
@@ -150,6 +150,7 @@ in
         DynamicUser = true;
         Restart = "always";
         ExecStart = "${lib.getExe' cfg.package "soju"} -config ${cfg.configFile}";
+        ExecReload = "${lib.getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
         StateDirectory = "soju";
         RuntimeDirectory = "soju";
         WorkingDirectory = stateDir;
