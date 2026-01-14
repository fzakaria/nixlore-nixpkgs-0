From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycelium: 0.6.1 -> 0.7.1
Date: Wed, 14 Jan 2026 11:45:05 +0000
Message-ID: <446413.c3749175469@nixpkgs.nixlore.dev>
In-Reply-To: <446413@nixpkgs.nixlore.dev>
References: <446413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446413#issuecomment-3749175469
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should probably check the NixOS module:
> > ```
> > This release changes the default location of the private key used to derive the local IP address. If you upgrade to this version and want to keep your IP/subnet, and don't set the -k/--key-file flag, move your key file to the new default location or add the flag pointing to your existing key file.
> > ```
> 
> I think we're good - we already always pass `--key-file` explicitly to the ExecStart line:
> 
> https://github.com/NixOS/nixpkgs/blob/bba80405d8d745debf35b76fb92616404ee8aafa/nixos/modules/services/networking/mycelium.nix#L110-L114
> 
> The option description however might be wrong:
> 
> https://github.com/NixOS/nixpkgs/blob/bba80405d8d745debf35b76fb92616404ee8aafa/nixos/modules/services/networking/mycelium.nix#L33
> 
> The new default would be something like `$HOME/.local/share/mycelium/priv_key.bin`, but I don't think that's gonna make much sense for our NixOS module, which uses a user only for mycelium.
> 
> So my suggestion would be to update the description and replace that line with:
> 
> ```
>          If unset, the location `/var/lib/mycelium/key.bin` will be used. 
> ```
> 
> @r-vdp, @Lassulus, thoughts?

Makes perfect sense for me!
