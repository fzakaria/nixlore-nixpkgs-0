From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-serve: init declarative Tailscale services module
Date: Wed, 21 Jan 2026 11:23:10 +0000
Message-ID: <482230.rc2712132188@nixpkgs.nixlore.dev>
In-Reply-To: <482230.patch.b463561b2aa1@nixpkgs.nixlore.dev>
References: <482230@nixpkgs.nixlore.dev> <482230.patch.b463561b2aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482230#discussion_r2712132188
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-serve.nix b/nixos/modules/services/networking/tailscale-serve.nix
> @@ -0,0 +1,151 @@
> [...]
> +    enable = lib.mkEnableOption "Tailscale Serve configuration";
> +
> +    configFile = lib.mkOption {
> +      type = lib.types.nullOr lib.types.path;
> +      default = null;
> +      description = ''
> +        Path to a Tailscale Serve configuration file in JSON format.
> +        If set, this takes precedence over {option}`services`.

```suggestion
        If set, this takes precedence over {option}`services.tailscale.serve.services`.
```
Does this link work? I assumed it needed the full attribute path.
