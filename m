From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/networkd: explicitly include networkd config in /etc
Date: Sat, 10 Oct 2026 23:03:19 +0000
Message-ID: <572608.rc4239518562@nixpkgs.nixlore.dev>
In-Reply-To: <572608.rc4239280205@nixpkgs.nixlore.dev>
References: <572608@nixpkgs.nixlore.dev> <572608.rc4239280205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572608#discussion_r4239518562
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -4345,6 +4345,36 @@ let
> [...]
> +    "80-namespace-ns-tun.network"
> +    "80-namespace-ns.link"
> +    "80-namespace-ns.network"
> +    "80-vm-vt.link"
> +    "80-vm-vt.network"
> +    "80-wifi-adhoc.network"
> +    "99-default.link"
> +  ];

That has actually been a recurring source of issues, albeit very mild ones. It'd be nice if systemd could just be automatically walked with e.g. `systemd.packages` and `systemd.tmpfiles.packages` the way everything else is (I *think* that would be ok since the services whose nixos modules aren't enabled wouldn't have `wantedBy`, but I'm getting off topic). I'm not sure if a `packages`-style shape is right for networkd or not, but in general I'd rather see us moving away from these lists of upstream files.

All that said, it's really not that bad, and a simple test to check that the list has all the files in `${systemd}/lib/systemd/network` would be a fine way to make sure we update the list when new files are added upstream, which is the only real issue with lists like these.
