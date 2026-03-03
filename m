From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ship correct NFS modules when mounting from initrd
Date: Tue, 03 Mar 2026 20:36:46 +0000
Message-ID: <492102.rc2880360460@nixpkgs.nixlore.dev>
In-Reply-To: <492102.patch.7cf07e95518e@nixpkgs.nixlore.dev>
References: <492102@nixpkgs.nixlore.dev> <492102.patch.7cf07e95518e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492102#discussion_r2880360460
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
> @@ -45,9 +45,8 @@ import ../make-test-python.nix (
>            virtualisation.fileSystems = {
>              "/data" = {
>                device = "server.nfs.test:/";
> -              fsType = "nfs";
> +              fsType = "nfs4";
>                options = [
> -                "nfsvers=4"

We should use `nfsvers` here.
The man page nfs(5):
```
The fstype field contains "nfs".  Use of the "nfs4" fstype in /etc/fstab is deprecated.
```
Is there a reason why you changed that here? It seems disconnected from the main issue (the test does not need the nfs module in the initrd?).
