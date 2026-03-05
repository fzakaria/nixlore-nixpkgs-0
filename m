From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ship correct NFS modules when mounting from initrd
Date: Thu, 05 Mar 2026 13:03:45 +0000
Message-ID: <492102.rc2889859242@nixpkgs.nixlore.dev>
In-Reply-To: <492102.rc2880360460@nixpkgs.nixlore.dev>
References: <492102@nixpkgs.nixlore.dev> <492102.rc2880360460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492102#discussion_r2889859242
X-GitHub-Login: concatime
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

I changed it to reflect that `nfs4` was also an acceptable value. And I naively thought it was the right value because that's what `mount` returns.
```
$ mount | grep nfs
example.com:/nfs/dist on /nfs/dist type nfs4 (rw,relatime,vers=4.2,rsize=1048576,wsize=1048576,namlen=255,hard,proto=tcp,timeo=600,retrans=2,sec=sys,clientaddr=10.4.214.201,local_lock=none,addr=10.4.214.200)
```
I did not know it was deprecated. I should have RTFM I guess.. I'll revert this change then.
