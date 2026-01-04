From: "Cody Allen" <cody@brainf.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec-firewall-bouncer: add CAP_NET_RAW if needed
Date: Sun, 04 Jan 2026 01:04:32 +0000
Message-ID: <476753.patch.44a13af0dfb8@nixpkgs.nixlore.dev>
In-Reply-To: <476753@nixpkgs.nixlore.dev>
References: <476753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476753/commits/44a13af0dfb88bc7c65998054372ce5c85801dec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the `CAP_NET_RAW` capibility, the Crowdsec firewall bouncer
worked for nftables but not for iptables or ipset. For iptables or ipset
we now add the `CAP_NET_RAW` capability so it can open the socket to
ipset.

(cherry picked from commit fbf15de51b4e030b784c456e9f4ebfadb5a25b47)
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
