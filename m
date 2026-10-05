From: "Davide Hug" <d@videhug.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-init: fix writing ssh host key to console
Date: Mon, 05 Oct 2026 22:45:51 +0000
Message-ID: <570654.patch.3f5843fff504@nixpkgs.nixlore.dev>
In-Reply-To: <570654@nixpkgs.nixlore.dev>
References: <570654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570654/commits/3f5843fff504f0f7a23cafdffd7408966e7d2d8e
X-GitHub-Login: videda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloud-init expects a helper script under a cloud-init subdirectory of
libexec, while the nixpkgs cloud-init package installs it directly under
libexec. The effect is that SSH host keys and fingerprints are not
printed to the console.

More precisely, the `cloudinit/config/cc_keys_to_console.py` module uses
a helper to print the ssh host public keys and fingerprints to console.
It expects that helper at
`<libexec>/cloud-init/write-ssh-key-fingerprints`, but this package
installs it at `<libexec>/write-ssh-key-fingerprints` instead, producing
this warning (`journalctl -u cloud-final`):

cc_keys_to_console.py[WARNING]: Unable to activate module keys-to-console, helper tool not found at /nix/store/<...>-cloud-init-25.2/lib/python3.13/site-packages/cloudinit/distros/../../../../../libexec/cloud-init/write-ssh-key-fingerprints

Fix this by installing the helper under the cloud-init  subdirectory,
and updating the wrapProgram loop to match the new path.

Also add a regression test to nixos/tests/cloud-init.nix, asserting that
SSH host key fingerprints get logged on boot.

Assisted-by: Claude Code (Claude Sonnet 5)
---
 nixos/tests/cloud-init.nix             | 3 +++
 pkgs/by-name/cl/cloud-init/package.nix | 4 ++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/cloud-init.nix b/nixos/tests/cloud-init.nix
index 50da2934ea23..9eb28c936190 100644
--- a/nixos/tests/cloud-init.nix
+++ b/nixos/tests/cloud-init.nix
@@ -78,6 +78,9 @@ in
     unnamed.wait_for_unit("cloud-init-local.service")
     unnamed.wait_for_unit("cloud-final.service")
 
+    # SSH host key fingerprints must be printed to the console on boot (regression test)
+    unnamed.succeed("journalctl -t cloud-init | grep -q 'BEGIN SSH HOST KEY FINGERPRINTS'")
+
     unnamed.succeed("cat /tmp/cloudinit-write-file | grep -q 'cloudinit'")
 
     # install snakeoil ssh key and provision .ssh/config file
diff --git a/pkgs/by-name/cl/cloud-init/package.nix b/pkgs/by-name/cl/cloud-init/package.nix
index 15576c0873b6..513d104005ed 100644
--- a/pkgs/by-name/cl/cloud-init/package.nix
+++ b/pkgs/by-name/cl/cloud-init/package.nix
@@ -50,8 +50,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   '';
 
   postInstall = ''
-    install -D -m755 ./tools/write-ssh-key-fingerprints $out/libexec/write-ssh-key-fingerprints
-    for i in $out/libexec/*; do
+    install -D -m755 ./tools/write-ssh-key-fingerprints $out/libexec/cloud-init/write-ssh-key-fingerprints
+    for i in $out/libexec/cloud-init/*; do
       wrapProgram $i --prefix PATH : "${lib.makeBinPath [ openssh ]}"
     done
   '';
