From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: Add test for key import/export
Date: Thu, 31 Jul 2025 13:55:22 +0000
Message-ID: <427474.c3140073613@nixpkgs.nixlore.dev>
In-Reply-To: <427474@nixpkgs.nixlore.dev>
References: <427474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427474#issuecomment-3140073613
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I struggled with this for a while but now I think I figured it out.

Apparently, `ipfs key export` wants to interact directly with the Kubo repo, instead of communicating with the daemon, unlike all other commands (as far as I'm aware). This seems to be because you're not supposed to be able to read any secrets via the API.
If I try to run `ipfs --api /ip4/127.0.0.1/tcp/2324 key export ...`, it outputs the error message `Error: api flag specified but command cannot be run on the daemon`.
As far as I'm aware, you can only read secrets if you're the same user as the Kubo daemon (or root) and can read all files in the Kubo repo (usually `/var/lib/ipfs`).

Running `ipfs key export` as the ipfs user (or as root) and setting the environment variable `IPFS_PATH` to the correct value (`/mnt/ipfs` in the test but `/var/lib/ipfs` by default) makes the test work but I admit that this is not a particularly user-friendly or intuitive solution:
```diff
--- a/nixos/tests/kubo/kubo.nix
+++ b/nixos/tests/kubo/kubo.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ config, lib, ... }:
 {
   name = "kubo";
   meta = with lib.maintainers; {
@@ -41,7 +41,7 @@
 
     with subtest("Generate and export key"):
         machine.succeed("su alice -l -c 'ipfs key gen test-export'")
-        machine.succeed("su alice -l -c 'ipfs key export test-export -f pem-pkcs8-cleartext -o export.pem'")
+        machine.succeed("""sudo -u ipfs "IPFS_PATH=${config.nodes.machine.services.kubo.dataDir}" ipfs key export test-export -f pem-pkcs8-cleartext -o export.pem""")
 
     machine.stop_job("ipfs")
```

The original reason for implementing the current workaround with `IPFS_PATH` pointing to a fake kubo repo with just the `api` file inside of it was that some files like `/var/lib/ipfs/config` are only readable by the owner of that file and not readable by the group. If those files exist, most ipfs commands want to read them, even if they don't have the permission to do so and even though they shouldn't need to read them.
One simple way to fix this would be to patch Kubo to give the files `-rw-r-----` permissions instead of `-rw-------`. I'm not a fan of this approach as it weakens the security a bit. The config file contains secrets like the identity private key. Currently, normal users on the system, which are part of the ipfs group, don't have permission to read those secrets directly and I'm not aware of any `ipfs` commands that will show these secrets (by reading them through the daemon). Changing the permissions would allow users, which are in the ipfs group, to impersonate the Kubo node.

I think the best way to deal with this problem is to document how to do this in the NixOS wiki and perhaps by patching the Kubo source code to print a helpful error message when this situation is detected. What do you think?
