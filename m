From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/swap: trigger device readiness
Date: Fri, 26 Jun 2026 02:12:44 +0000
Message-ID: <535450.patch.cea6e19df9c5@nixpkgs.nixlore.dev>
In-Reply-To: <535450@nixpkgs.nixlore.dev>
References: <535450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535450/commits/cea6e19df9c59f0c42d2821244c80e8e62b19378
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempts to fix https://github.com/nixos/nixpkgs/issues/524389

(cherry picked from commit a8f871c1483115f0480ebee2f756141952a065d9)
---
 nixos/modules/config/swap.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index 334b0c84f67a..c99fd3ddf162 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -334,6 +334,7 @@ in
                   )
                 } ${sw.device} ${sw.deviceName}
                 mkswap ${sw.realDevice}
+                ${lib.optionalString sw.isDevice "udevadm trigger ${sw.realDevice}"}
               ''}
             '';
             enableStrictShellChecks = true;
