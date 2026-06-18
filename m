From: "signaleleven" <michael.sacchi@signal-eleven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vmalert: fix rules option example to use 'groups' not 'group'
Date: Thu, 18 Jun 2026 13:34:16 +0000
Message-ID: <532983.patch.11d16b12d5a7@nixpkgs.nixlore.dev>
In-Reply-To: <532983@nixpkgs.nixlore.dev>
References: <532983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532983/commits/11d16b12d5a73122208514c7bbebe6f1707ff8b0
X-GitHub-Login: signaleleven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vmalert rule file format follows the Prometheus convention with groups (plural) as the top-level key. The existing example uses group (singular) which causes vmalert to reject the generated config with "unknown fields in config: group".
---
 nixos/modules/services/monitoring/vmalert.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/vmalert.nix b/nixos/modules/services/monitoring/vmalert.nix
index 6dc6a6dc6043..0061ccab1598 100644
--- a/nixos/modules/services/monitoring/vmalert.nix
+++ b/nixos/modules/services/monitoring/vmalert.nix
@@ -137,7 +137,7 @@ in
               type = format.type;
               default = { };
               example = {
-                group = [
+                groups = [
                   {
                     name = "TestGroup";
                     rules = [
