From: "Cody Allen" <cody@brainf.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec-firewall-bouncer: add CAP_NET_RAW if needed
Date: Thu, 06 Nov 2025 16:15:29 +0000
Message-ID: <459188.patch.fbf15de51b4e@nixpkgs.nixlore.dev>
In-Reply-To: <459188@nixpkgs.nixlore.dev>
References: <459188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459188/commits/fbf15de51b4e030b784c456e9f4ebfadb5a25b47
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the `CAP_NET_RAW` capibility, the Crowdsec firewall bouncer
worked for nftables but not for iptables or ipset. For iptables or ipset
we now add the `CAP_NET_RAW` capability so it can open the socket to
ipset.
---
 nixos/modules/services/security/crowdsec-firewall-bouncer.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
index 5091ba4156a4..aae9c9683e6e 100644
--- a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
+++ b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
@@ -371,7 +371,8 @@ in
               AmbientCapabilities = [
                 # Needed to be able to manipulate the rulesets
                 "CAP_NET_ADMIN"
-              ];
+              ]
+              ++ lib.optional ((cfg.settings.mode == "iptables") || (cfg.settings.mode == "ipset")) "CAP_NET_RAW";
               CapabilityBoundingSet = AmbientCapabilities;
               SystemCallFilter = [
                 "@system-service"
