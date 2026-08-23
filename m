From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.anubis: migrate to systemd-nspawn
Date: Sun, 23 Aug 2026 06:38:17 +0000
Message-ID: <555642.patch.b6edded6c037@nixpkgs.nixlore.dev>
In-Reply-To: <555642@nixpkgs.nixlore.dev>
References: <555642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555642/commits/b6edded6c037062e184fe0bcfaf495bc4e28fedf
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/anubis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/anubis.nix b/nixos/tests/anubis.nix
index 8dcc3ef496c7..576a3be1e132 100644
--- a/nixos/tests/anubis.nix
+++ b/nixos/tests/anubis.nix
@@ -7,7 +7,7 @@
     ryand56
   ];
 
-  nodes.machine =
+  containers.machine =
     { config, pkgs, ... }:
     {
       environment.etc."anubis-botPolicy.json".text = lib.generators.toJSON { } {
