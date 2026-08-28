From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vault-agent: make the start limit overridable
Date: Fri, 28 Aug 2026 09:55:16 +0000
Message-ID: <557337.patch.2d8e4e18102c@nixpkgs.nixlore.dev>
In-Reply-To: <557337@nixpkgs.nixlore.dev>
References: <557337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557337/commits/2d8e4e18102cc49969c8d4714dce4750c8cd29e3
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 starts per minute is stricter than systemd's own default of 5 per 10
seconds, and an agent whose backend is briefly unreachable can reach it
and stay dead. Defined at ordinary priority it cannot be relaxed without
`mkForce`; `mkDefault` lets a consumer set its own.

Assisted-by: Claude:claude-opus-5
---
 nixos/modules/services/security/vault-agent.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index 81f66691eae7..4c560c495352 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -101,8 +101,8 @@ let
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       path = [ pkgs.getent ];
-      startLimitIntervalSec = 60;
-      startLimitBurst = 3;
+      startLimitIntervalSec = lib.mkDefault 60;
+      startLimitBurst = lib.mkDefault 3;
       serviceConfig = {
         User = instance.user;
         Group = instance.group;
