From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crowdsec-firewall-bouncer: fix "error while reading yaml file"
Date: Mon, 16 Mar 2026 21:12:13 +0000
Message-ID: <500515.patch.28a3448e4e15@nixpkgs.nixlore.dev>
In-Reply-To: <500515@nixpkgs.nixlore.dev>
References: <500515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500515/commits/28a3448e4e15126500f97e70980ce36cfe7c63d2
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts 84fa356 which introduced a regression.
Not using a wrapper script results in `cscli` trying to use a default
config in /etc/crowdsec/config.yaml and fail.
---
 nixos/modules/services/security/crowdsec-firewall-bouncer.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
index a33bc55079c0..5ea3fd6c70ad 100644
--- a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
+++ b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
@@ -231,7 +231,8 @@ in
           after = [ "crowdsec.service" ];
           wants = after;
           script = ''
-            cscli=${lib.getExe' config.services.crowdsec.package "cscli"}
+            # Need to use a `cscli` wrapper which sets `--config` to correct path.
+            cscli=/run/current-system/sw/bin/cscli
             if $cscli bouncers list --output json | ${lib.getExe pkgs.jq} -e -- ${lib.escapeShellArg "any(.[]; .name == \"${cfg.registerBouncer.bouncerName}\")"} >/dev/null; then
               # Bouncer already registered. Verify the API key is still present
               if [ ! -f ${apiKeyFile} ]; then
