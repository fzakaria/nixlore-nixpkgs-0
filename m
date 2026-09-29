From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bind: always restart systemd service
Date: Tue, 29 Sep 2026 01:29:37 +0000
Message-ID: <568072.patch.9054a8616687@nixpkgs.nixlore.dev>
In-Reply-To: <568072@nixpkgs.nixlore.dev>
References: <568072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568072/commits/9054a8616687fc429c19a95351e8904679561719
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index f3ae35ecd397..24b20a45f466 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -372,6 +372,7 @@ in
       '';
 
       serviceConfig = {
+        Restart = "always";
         Type = "notify-reload";
         ExecStart = "${bindNamedExe} -f ${lib.optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} ${lib.concatStringsSep " " cfg.extraArgs}";
         User = bindUser;
