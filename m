From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests: don't build nspawn tests on hydra.nixos.org
Date: Thu, 26 Mar 2026 11:54:33 +0000
Message-ID: <503721.patch.ec2c7515b3f2@nixpkgs.nixlore.dev>
In-Reply-To: <503721@nixpkgs.nixlore.dev>
References: <503721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503721/commits/ec2c7515b3f23ac535d05e7675ce2a56a2abd559
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-test-driver/containers.nix | 2 ++
 nixos/tests/test-containers-bittorrent.nix   | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/tests/nixos-test-driver/containers.nix b/nixos/tests/nixos-test-driver/containers.nix
index 073e2de28bd6..6f27a59255fa 100644
--- a/nixos/tests/nixos-test-driver/containers.nix
+++ b/nixos/tests/nixos-test-driver/containers.nix
@@ -2,6 +2,8 @@
 {
   name = "containers";
   meta.maintainers = with pkgs.lib.maintainers; [ jfly ];
+  # https://github.com/NixOS/infra/issues/987
+  meta.hydraPlatforms = [ ];
 
   nodes = {
     n1 = {
diff --git a/nixos/tests/test-containers-bittorrent.nix b/nixos/tests/test-containers-bittorrent.nix
index aeac191cdc2e..478f76dadd34 100644
--- a/nixos/tests/test-containers-bittorrent.nix
+++ b/nixos/tests/test-containers-bittorrent.nix
@@ -51,6 +51,8 @@ in
     maintainers = [
       lib.maintainers.kmein
     ];
+    # https://github.com/NixOS/infra/issues/987
+    hydraPlatforms = [ ];
   };
 
   containers = {
