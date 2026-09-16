From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 15:18:14 +0000
Message-ID: <563922.rc4027669399@nixpkgs.nixlore.dev>
In-Reply-To: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4027669399
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -585,6 +585,23 @@ in
> [...]
> +            default = "always";
> +            description = ''
> +              Cache policy for the virtiofs daemon.
> +
> +              For details refer to the [virtiofsd documentation](https://virtio-fs.gitlab.io/virtiofsd/doc/virtiofsd/passthrough/enum.CachePolicy.html).
> +
> +              Effective on Linux hosts only.
> +              Ignored when using VirtFS (9P) on non-Linux hosts.

nit: This last sentence (sort of) implies that if we were to use 9P on Linux hosts, this setting would not be ignored. That's not the case, though.

Some ideas, feel free to take one, build your own, or ignore this entire nit:


```suggestion
              Ignored when using VirtFS (9P).
```

Or

```suggestion
              Ignored when using VirtFS (9P) (the default on non-Linux hosts).
```
