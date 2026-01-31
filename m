From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 31 Jan 2026 14:59:58 +0000
Message-ID: <483360.rc2749655114@nixpkgs.nixlore.dev>
In-Reply-To: <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2749655114
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,92 @@
> [...]
> +        `scx` package to use. `scx.full`, which includes all schedulers, is the default.
> +        You may choose a minimal package, such as `pkgs.scx.rustscheds`.
> +
> +        ::: {.note}
> +        Overriding this does not change the default scheduler; you should set `services.scx-loader.config.default_scheduler` for it.
> +        :::
> +      '';
> +    };

Only an handful of scx schedulers are supported, all of which part of `scx.rustscheds`: 
```
scxctl list
supported schedulers: ["beerland", "bpfland", "cosmos", "flash", "lavd", "p2dq", "tickless", "rustland", "rusty"]
```

I think we should keep this option, but default to `pkgs.scx.rustscheds`.
