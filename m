From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/victorialogs: migrate to container test
Date: Wed, 10 Jun 2026 07:37:08 +0000
Message-ID: <530249.patch.88cf618bf6a7@nixpkgs.nixlore.dev>
In-Reply-To: <530249@nixpkgs.nixlore.dev>
References: <530249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530249/commits/88cf618bf6a7eb17ec49ffafac64d512f68e4b20
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/victorialogs/local-write.nix               | 2 +-
 nixos/tests/victorialogs/remote-write-with-vlagent.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/victorialogs/local-write.nix b/nixos/tests/victorialogs/local-write.nix
index 894394e2365f..6afc8e33378a 100644
--- a/nixos/tests/victorialogs/local-write.nix
+++ b/nixos/tests/victorialogs/local-write.nix
@@ -3,7 +3,7 @@
   name = "victorialogs-local-write";
   meta.maintainers = with lib.maintainers; [ marie ];
 
-  nodes.machine =
+  containers.machine =
     { pkgs, ... }:
     {
       services.victorialogs.enable = true;
diff --git a/nixos/tests/victorialogs/remote-write-with-vlagent.nix b/nixos/tests/victorialogs/remote-write-with-vlagent.nix
index e2bdc395d20e..115ce2665743 100644
--- a/nixos/tests/victorialogs/remote-write-with-vlagent.nix
+++ b/nixos/tests/victorialogs/remote-write-with-vlagent.nix
@@ -9,7 +9,7 @@ in
   name = "victorialogs-remote-write-with-vlagent";
   meta.maintainers = [ lib.maintainers.shawn8901 ];
 
-  nodes.server =
+  containers.server =
     { pkgs, ... }:
     {
       networking.firewall.allowedTCPPorts = [ 9428 ];
@@ -20,7 +20,7 @@ in
       };
     };
 
-  nodes.client =
+  containers.client =
     { pkgs, ... }:
     {
       services.vlagent = {
