From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nullmailer: init
Date: Wed, 29 Oct 2025 12:07:16 +0000
Message-ID: <452850.rc2472748449@nixpkgs.nixlore.dev>
In-Reply-To: <452850.patch.f77e2d97a4b7@nixpkgs.nixlore.dev>
References: <452850@nixpkgs.nixlore.dev> <452850.patch.f77e2d97a4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452850#discussion_r2472748449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nullmailer.nix b/nixos/tests/nullmailer.nix
> @@ -0,0 +1,85 @@
> [...]
> +          name = "eth1";
> +          networkConfig.Address = "10.0.0.2/24";
> +        };
> +
> +        services.nullmailer = {
> +          enable = true;
> +          config = {
> +            me = "${config.networking.hostName}.${config.networking.domain}";

```suggestion
            me = "${config.networking.fqdn}";
```
so that in case someone copies it, they copy the correct thing
