From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: fix networking eval outside the test framework
Date: Tue, 28 Jul 2026 14:03:02 +0000
Message-ID: <546700.patch.d74fa360accd@nixpkgs.nixlore.dev>
In-Reply-To: <546700@nixpkgs.nixlore.dev>
References: <546700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546700/commits/d74fa360accdee89a951e250d887b28f309d6863
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

68e2e2bde301 ("nixos/test-driver: fix eval with noUserModules")
moved the guest-networking-options.nix import from qemu-vm.nix into the
test framework's baseModules, but the nixos-rebuild-target-host and nixops
tests also depend on it internally. Import it explicitly in these configs.
---
 nixos/tests/nixops/legacy/base-configuration.nix | 1 +
 nixos/tests/nixos-rebuild-target-host.nix        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/tests/nixops/legacy/base-configuration.nix b/nixos/tests/nixops/legacy/base-configuration.nix
index f7c15f3fe1ff..13fc9ad6cd28 100644
--- a/nixos/tests/nixops/legacy/base-configuration.nix
+++ b/nixos/tests/nixops/legacy/base-configuration.nix
@@ -20,6 +20,7 @@ in
 {
   imports = [
     (modulesPath + "/virtualisation/qemu-vm.nix")
+    (modulesPath + "/virtualisation/guest-networking-options.nix")
     (modulesPath + "/testing/test-instrumentation.nix")
   ];
   virtualisation.writableStore = true;
diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index ae872a205a0e..7245dbc1c0bd 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -116,6 +116,7 @@
             { lib, modulesPath, ... }: {
               imports = [
                 (modulesPath + "/virtualisation/qemu-vm.nix")
+                (modulesPath + "/virtualisation/guest-networking-options.nix")
                 (modulesPath + "/testing/test-instrumentation.nix")
                 (modulesPath + "/../tests/common/user-account.nix")
                 (lib.modules.importJSON ./target-configuration.json)
