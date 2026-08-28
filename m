From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vault-agent: do not stop the agent across a switch
Date: Fri, 28 Aug 2026 09:47:19 +0000
Message-ID: <557332.patch.1a402de8e3b7@nixpkgs.nixlore.dev>
In-Reply-To: <557332@nixpkgs.nixlore.dev>
References: <557332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557332/commits/1a402de8e3b7628f66de1e4946876a47e833d3ba
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A service that renders its secrets through the agent and carries
`stopIfChanged = false` is restarted in place, so it comes back while the
agent is still stopped and waits on secrets nothing is rendering.
nginx.service is the common case. Restarting the agent rather than
stopping and starting it keeps the templates available across the
switch.

Assisted-by: Claude:claude-opus-5
---
 nixos/modules/services/security/vault-agent.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index 81f66691eae7..87c79174d8c7 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -101,6 +101,9 @@ let
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       path = [ pkgs.getent ];
+      # A consumer that also sets `stopIfChanged = false` would otherwise wait
+      # for its secrets while this agent is still stopped. nginx does this.
+      stopIfChanged = false;
       startLimitIntervalSec = 60;
       startLimitBurst = 3;
       serviceConfig = {
