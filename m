From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: disable `nixosTests.nixos-test-driver.containers` for now
Date: Tue, 24 Mar 2026 11:39:47 +0000
Message-ID: <503014.patch.39cb250ae878@nixpkgs.nixlore.dev>
In-Reply-To: <503014@nixpkgs.nixlore.dev>
References: <503014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503014/commits/39cb250ae87814d87458c1a63d148979b23e189d
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're unsure about exposing `/dev/net` in the build sandbox. Until we
figure that out (tracked by https://github.com/NixOS/infra/issues/987),
let's just disable the test that requires `/dev/net` (note: this is not
a strict requirement for tests that use test containers, it only applies
to tests that test networking between test containers and qemu vms).
---
 nixos/tests/all-tests.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 638afcb5f721..fc840e483ace 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -150,7 +150,9 @@ in
     node-name = runTest ./nixos-test-driver/node-name.nix;
     busybox = runTest ./nixos-test-driver/busybox.nix;
     console-log = runTest ./nixos-test-driver/console-log.nix;
-    containers = runTest ./nixos-test-driver/containers.nix;
+    # Disabled until we figure out if we want to expose `/dev/net` in the build
+    # sandbox on Hydra. See <https://github.com/NixOS/infra/issues/987>.
+    # containers = runTest ./nixos-test-driver/containers.nix;
     driver-timeout =
       pkgs.runCommand "ensure-timeout-induced-failure"
         {
