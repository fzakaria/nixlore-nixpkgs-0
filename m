From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nixos-rebuild-target-host: fix guest networking
Date: Tue, 21 Jul 2026 08:43:34 +0000
Message-ID: <544102.patch.0239196dc63f@nixpkgs.nixlore.dev>
In-Reply-To: <544102@nixpkgs.nixlore.dev>
References: <544102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544102/commits/0239196dc63f2ee8a8cc447a5022eb21775dda1e
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have been broken for a while now...
https://hydra.nixos.org/job/nixos/unstable/nixos.tests.nixos-rebuild-target-host.x86_64-linux/all
---
 nixos/tests/nixos-rebuild-target-host.nix | 1 +
 1 file changed, 1 insertion(+)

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
