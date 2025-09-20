From: "Fabian Cholewinski" <219463492+fabiancholewinski1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] privoxy: Allow multiple listen-address options
Date: Sat, 20 Sep 2025 23:49:59 +0000
Message-ID: <444802.patch.e0470c53ebd3@nixpkgs.nixlore.dev>
In-Reply-To: <444802@nixpkgs.nixlore.dev>
References: <444802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444802/commits/e0470c53ebd387cc61bbb817707681de234e1ac7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change type of services.privoxy.settings.listen-address from str to
either str (listOf str).  The latter allows providing a list which
results in multiple list-address entries in privoxy.conf.

(cherry picked from commit 9f7f75f801a99e15a1f9d559a93e25265c269834)
---
 nixos/modules/services/networking/privoxy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/privoxy.nix b/nixos/modules/services/networking/privoxy.nix
index 64ceb30d0fa5..35ad8a4efae7 100644
--- a/nixos/modules/services/networking/privoxy.nix
+++ b/nixos/modules/services/networking/privoxy.nix
@@ -145,7 +145,7 @@ in
         freeformType = configType;
 
         options.listen-address = mkOption {
-          type = types.str;
+          type = types.either types.str (types.listOf types.str);
           default = "127.0.0.1:8118";
           description = "Pair of address:port the proxy server is listening to.";
         };
