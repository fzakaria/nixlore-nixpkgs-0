From: "signaleleven" <michael.sacchi@signal-eleven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vmalert: fix rules option example to use 'groups' not 'group'
Date: Thu, 18 Jun 2026 13:38:44 +0000
Message-ID: <532984.patch.5328f135c72d@nixpkgs.nixlore.dev>
In-Reply-To: <532984@nixpkgs.nixlore.dev>
References: <532984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532984/commits/5328f135c72def8443495af711a625a59b4823a4
X-GitHub-Login: signaleleven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vmalert rule file format follows the Prometheus convention with groups (plural) as the top-level key. The existing example uses group (singular) which causes vmalert to reject the generated config with "unknown fields in config: group".
I verified the corrected example is accepted by vmalert without the unknown fields error.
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
