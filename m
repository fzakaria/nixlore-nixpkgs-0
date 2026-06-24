From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.blint: migrateo to container runtime
Date: Wed, 24 Jun 2026 22:26:36 +0000
Message-ID: <535091.patch.307bd1baa6c7@nixpkgs.nixlore.dev>
In-Reply-To: <535091@nixpkgs.nixlore.dev>
References: <535091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535091/commits/307bd1baa6c72ebdf38adcd4c8694d3fc461d1b5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lighter and significantly faster.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/blint.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/blint.nix b/nixos/tests/blint.nix
index ea0a14cb4b1f..3438f4926f82 100644
--- a/nixos/tests/blint.nix
+++ b/nixos/tests/blint.nix
@@ -14,7 +14,7 @@
     ]
     ++ teams.ngi.members;
 
-  nodes.machine = {
+  containers.machine = {
     environment.systemPackages = with pkgs; [
       blint
       jq
