From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/bind: use systemd service type notify-reload
Date: Tue, 29 Sep 2026 01:29:36 +0000
Message-ID: <568072.patch.115e2cd79c22@nixpkgs.nixlore.dev>
In-Reply-To: <568072@nixpkgs.nixlore.dev>
References: <568072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568072/commits/115e2cd79c224213533c0f754dc021c34ff72b5e
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 0f1e12058f09..f3ae35ecd397 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -372,10 +372,8 @@ in
       '';
 
       serviceConfig = {
-        Type = "forking"; # Set type to forking, see https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=900788
-        ExecStart = "${bindNamedExe} ${lib.optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} ${lib.concatStringsSep " " cfg.extraArgs}";
-        ExecReload = "${bindRndcExe} -k '${bindRndcKeyFile}' reload";
-        ExecStop = "${bindRndcExe} -k '${bindRndcKeyFile}' stop";
+        Type = "notify-reload";
+        ExecStart = "${bindNamedExe} -f ${lib.optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} ${lib.concatStringsSep " " cfg.extraArgs}";
         User = bindUser;
         RuntimeDirectory = "named";
         RuntimeDirectoryPreserve = "yes";
