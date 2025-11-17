From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-channel: default to channels.nixos.org
Date: Mon, 17 Nov 2025 23:01:05 +0000
Message-ID: <462728.patch.02742ffb70b6@nixpkgs.nixlore.dev>
In-Reply-To: <462728@nixpkgs.nixlore.dev>
References: <462728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462728/commits/02742ffb70b66bd2ab3e38cfd0ed7084df52bbea
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Infra is interested in deprecating the redirect over the domain apex
eventually, since it is just a redirect to channels.nixos.org, which
we can more reliably redistribute with a CDN.

The nixos.org domain currently offers no IPv6 due to issues we've had
with our DNS hoster. (cf. nixos/infra#873)

(cherry picked from commit 5d858facb2af0b04c90ab65cd1c72bb553bdcd45)
---
 nixos/modules/config/nix-channel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 9a8be52da59b..2ace97f0fee3 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -71,7 +71,7 @@ in
       defaultChannel = mkOption {
         internal = true;
         type = types.str;
-        default = "https://nixos.org/channels/nixos-25.05";
+        default = "https://channels.nixos.org/nixos-25.05";
         description = "Default NixOS channel to which the root user is subscribed.";
       };
     };
