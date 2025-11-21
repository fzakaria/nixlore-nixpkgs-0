From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zapret: mention that `blockcheck` requires `nftables` or `iptables`
Date: Fri, 21 Nov 2025 12:10:13 +0000
Message-ID: <463731.patch.1be0681b1ef3@nixpkgs.nixlore.dev>
In-Reply-To: <463731@nixpkgs.nixlore.dev>
References: <463731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463731/commits/1be0681b1ef33b314d3dac0a4083c7493a6a92b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 81591c99148b0d83bc1d05f3a25d632846c14995)
---
 nixos/modules/services/networking/zapret.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index ee4177736496..b07e5b4acd0c 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -37,7 +37,7 @@ in
         Specify the bypass parameters for Zapret binary.
         There are no universal parameters as they vary between different networks, so you'll have to find them yourself.
 
-        This can be done by running the `blockcheck` binary from zapret package, i.e. `nix-shell -p zapret --command blockcheck`.
+        This can be done by running the `blockcheck` binary from zapret package, i.e. `nix-shell -p nftables zapret --command blockcheck` (or `iptables` instead of `nftables` if that is what your firewall is using).
         It'll try different params and then tell you which params are working for your network.
       '';
     };
