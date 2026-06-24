From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.dep-scan: migrate to container runtime
Date: Wed, 24 Jun 2026 22:31:29 +0000
Message-ID: <535092.patch.071f3de3c115@nixpkgs.nixlore.dev>
In-Reply-To: <535092@nixpkgs.nixlore.dev>
References: <535092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535092/commits/071f3de3c115843ee5466ca941e162f841d1ca07
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lighter and significantly faster.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/dep-scan.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/dep-scan.nix b/nixos/tests/dep-scan.nix
index 8d7bdde8578e..05298c004285 100644
--- a/nixos/tests/dep-scan.nix
+++ b/nixos/tests/dep-scan.nix
@@ -14,7 +14,7 @@
     ]
     ++ teams.ngi.members;
 
-  nodes.machine = {
+  containers.machine = {
     environment.systemPackages = with pkgs; [
       dep-scan
       jq
