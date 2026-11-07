From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/tests/radicle-ci-broker: fix credential provisioning
Date: Sat, 07 Nov 2026 15:32:43 +0000
Message-ID: <584537.patch.69714a68c429@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537/commits/69714a68c429be75870270d11c1b28a2261abbd5
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/radicle-ci-broker.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/radicle-ci-broker.nix b/nixos/tests/radicle-ci-broker.nix
index 5b431f56e20a..1dd750a0104f 100644
--- a/nixos/tests/radicle-ci-broker.nix
+++ b/nixos/tests/radicle-ci-broker.nix
@@ -19,8 +19,9 @@ in
   meta.maintainers = lib.teams.radicle.members;
 
   nodes.seed = {
-    virtualisation.credentials = {
-      "dev.radicle.node.secret".source = "${seed-ssh-keys.snakeOilEd25519PrivateKey}";
+    virtualisation.credentials."dev.radicle.node.secret" = {
+      source = "${seed-ssh-keys.snakeOilEd25519PrivateKey}";
+      mechanism = "fw_cfg";
     };
 
     services.radicle = {
