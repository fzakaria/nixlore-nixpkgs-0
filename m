From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] nixos/dnsmasq: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:57 +0000
Message-ID: <450232.patch.d17390c5390a@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/d17390c5390adc411d970f197312a456808ccfa6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnsmasq.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index 644e573f3bb9..d2a32b77b161 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -175,7 +175,6 @@ in
       wantedBy = [ "multi-user.target" ];
       path = [ dnsmasq ];
       preStart = ''
-        mkdir -m 755 -p ${stateDir}
         touch ${stateDir}/dnsmasq.leases
         chown -R dnsmasq ${stateDir}
         ${lib.optionalString cfg.resolveLocalQueries "touch /etc/dnsmasq-{conf,resolv}.conf"}
@@ -190,6 +189,8 @@ in
         ProtectSystem = true;
         ProtectHome = true;
         Restart = if cfg.alwaysKeepRunning then "always" else "on-failure";
+        StateDirectory = [ (baseNameOf stateDir) ];
+        StateDirectoryMode = "0755";
       };
       restartTriggers = [ config.environment.etc.hosts.source ];
     };
