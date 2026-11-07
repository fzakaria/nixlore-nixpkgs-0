From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/tests/radicle: fix credential provisioning
Date: Sat, 07 Nov 2026 15:32:42 +0000
Message-ID: <584537.patch.e034d29aea62@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537/commits/e034d29aea625a9cfa432f3948f199dd0d314f89
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/radicle.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
index b9bfd3b25ba8..9afbf9b02bf5 100644
--- a/nixos/tests/radicle.nix
+++ b/nixos/tests/radicle.nix
@@ -65,8 +65,9 @@ in
     seed = { pkgs, config, ... }: {
       imports = [ commonHostConfig ];
 
-      virtualisation.credentials = {
-        "dev.radicle.node.secret".source = "${seed-ssh-keys.snakeOilEd25519PrivateKey}";
+      virtualisation.credentials."dev.radicle.node.secret" = {
+        source = "${seed-ssh-keys.snakeOilEd25519PrivateKey}";
+        mechanism = "fw_cfg";
       };
 
       services.radicle = {
