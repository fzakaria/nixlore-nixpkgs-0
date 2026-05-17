From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.test-containers-bittorrent: enable in hydra
Date: Sun, 17 May 2026 21:11:06 +0000
Message-ID: <521374.patch.9289aa8a4bca@nixpkgs.nixlore.dev>
In-Reply-To: <521374@nixpkgs.nixlore.dev>
References: <521374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521374/commits/9289aa8a4bca26ed94046ddb424e091c68b39bab
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that https://github.com/NixOS/infra/pull/986 has landed, we can
enable container based tests that don't require the ability for
containers and vms to communicate.
---
 nixos/tests/nixos-test-driver/containers.nix | 7 ++++++-
 nixos/tests/test-containers-bittorrent.nix   | 2 --
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/nixos-test-driver/containers.nix b/nixos/tests/nixos-test-driver/containers.nix
index 6f27a59255fa..8f76c9f97b5b 100644
--- a/nixos/tests/nixos-test-driver/containers.nix
+++ b/nixos/tests/nixos-test-driver/containers.nix
@@ -2,7 +2,12 @@
 {
   name = "containers";
   meta.maintainers = with pkgs.lib.maintainers; [ jfly ];
-  # https://github.com/NixOS/infra/issues/987
+  # Relies upon /dev/net/tun, which is currently disabled in hydra due to
+  # security concerns [0].
+  # There is a PR [1] that will remove the requirement on /dev/net/tun. When/if
+  # that lands, we can run this test in hydra.
+  # [0]: https://github.com/NixOS/infra/issues/987#issuecomment-4261612652
+  # [1]: https://github.com/NixOS/nixpkgs/pull/512268
   meta.hydraPlatforms = [ ];
 
   nodes = {
diff --git a/nixos/tests/test-containers-bittorrent.nix b/nixos/tests/test-containers-bittorrent.nix
index 478f76dadd34..aeac191cdc2e 100644
--- a/nixos/tests/test-containers-bittorrent.nix
+++ b/nixos/tests/test-containers-bittorrent.nix
@@ -51,8 +51,6 @@ in
     maintainers = [
       lib.maintainers.kmein
     ];
-    # https://github.com/NixOS/infra/issues/987
-    hydraPlatforms = [ ];
   };
 
   containers = {
