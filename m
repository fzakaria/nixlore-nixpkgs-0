From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 08 Feb 2026 17:16:34 +0000
Message-ID: <478109.rc2779538220@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.01d5f7a0d966@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.01d5f7a0d966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2779538220
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -261,6 +280,7 @@ in
>    };
>  
>    config = {
> +    _module.args.allMachines = config.allMachines;

I think this is only a utility thing for the driver and nothing the user needs to be able to access in a similar way they need to access machines, right?

Just wondering if it would be sufficient to use `config.allMachines` internally rather than exposing it like this.
