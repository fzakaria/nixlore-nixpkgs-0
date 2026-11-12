From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/systemd-ssh-proxy: fix
Date: Thu, 12 Nov 2026 10:23:08 +0000
Message-ID: <587113.patch.bc4d671cafd7@nixpkgs.nixlore.dev>
In-Reply-To: <587113@nixpkgs.nixlore.dev>
References: <587113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587113/commits/bc4d671cafd78c8c740a93fa6bf35af3f0aef630
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now need to explicitly disable Nix in the container since #553728.

Additionally, systemd v261 changed where it stores the SSH sockets.
---
 nixos/tests/systemd-ssh-proxy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/systemd-ssh-proxy.nix b/nixos/tests/systemd-ssh-proxy.nix
index 38ae79ba9c1c..4f792ffec66c 100644
--- a/nixos/tests/systemd-ssh-proxy.nix
+++ b/nixos/tests/systemd-ssh-proxy.nix
@@ -1,7 +1,6 @@
 {
   pkgs,
   lib,
-  config,
   ...
 }:
 # This tests that systemd-ssh-proxy and systemd-ssh-generator work correctly with:
@@ -33,6 +32,7 @@ in
       containers.guest = {
         autoStart = true;
         config = {
+          nix.enable = false;
           users.users.root.openssh.authorizedKeys.keys = [ snakeOilEd25519PublicKey ];
           services.openssh = {
             enable = true;
@@ -55,7 +55,7 @@ in
 
     with subtest("ssh into a container with AF_UNIX"):
       virthost.wait_for_unit("container@guest.service")
-      virthost.wait_until_succeeds("ssh -i ~/.ssh/id_ed25519 unix/run/systemd/nspawn/unix-export/guest/ssh echo meow | grep meow")
+      virthost.wait_until_succeeds("ssh -i ~/.ssh/id_ed25519 unix/run/systemd/nspawn/guest/unix-export/ssh echo meow | grep meow")
 
     with subtest("elevate permissions using local ssh socket"):
       virthost.wait_for_unit("sshd-unix-local.socket")
