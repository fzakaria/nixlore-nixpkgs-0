From: "Lach" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: allow setting dnssec
Date: Mon, 01 Dec 2025 14:38:19 +0000
Message-ID: <466839.patch.c6c117ab54b9@nixpkgs.nixlore.dev>
In-Reply-To: <466839@nixpkgs.nixlore.dev>
References: <466839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466839/commits/c6c117ab54b90055fbc375e485a80a645572a617
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Netbird is now able to automatically disable DNSSEC for its own interface:

https://github.com/netbirdio/netbird/commit/b2a10780af2269c38c60b51db9dc77704e7a7922
(cherry picked from commit 524f06ec610b486983a187f363d54b8433c2b85d)
---
 nixos/modules/services/networking/netbird.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index c19cf7d88edb..82f323531caf 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -688,6 +688,7 @@ in
             "org.freedesktop.resolve1.set-default-route",
             "org.freedesktop.resolve1.set-dns-servers",
             "org.freedesktop.resolve1.set-domains",
+            "org.freedesktop.resolve1.set-dnssec",
           ];
           var users = ${builtins.toJSON (toHardenedClientList (client: client.user.name))};
 
