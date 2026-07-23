From: "mvitale1989" <mvitale1989@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Thu, 23 Jul 2026 17:21:02 +0000
Message-ID: <521006.rc3640056626@nixpkgs.nixlore.dev>
In-Reply-To: <521006.rc3638701774@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.rc3638701774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3640056626
X-GitHub-Login: mvitale1989
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netplan/package.nix b/pkgs/by-name/ne/netplan/package.nix
> @@ -9,68 +9,94 @@
> [...]
> -        netifaces
> -        dbus-python
> -        rich
> -      ]
> -    ))
>      libuuid
>      bash-completion
> +    iproute2

Netplan uses python's subprocess to invoke the `ip` tool, e.g. see [here](https://github.com/canonical/netplan/blob/1.2.2/netplan_cli/cli/utils.py#L176-L178).
My understanding is that `buildInputs` is for runtime dependencies, so I added iproute2 it there, but if it's not the correct place please let me know
