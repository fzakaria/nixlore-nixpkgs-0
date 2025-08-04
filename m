From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/olm: init; nixos/{olm,newt,pangolin,gerbil}: add documentation chapters
Date: Mon, 04 Aug 2025 23:38:01 +0000
Message-ID: <428592.rc2252795385@nixpkgs.nixlore.dev>
In-Reply-To: <428592.rc2251923491@nixpkgs.nixlore.dev>
References: <428592@nixpkgs.nixlore.dev> <428592.rc2251923491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428592#discussion_r2252795385
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin/clients.nix b/nixos/modules/services/networking/pangolin/clients.nix
> @@ -0,0 +1,232 @@
> [...]
> +    };
> +  });
> +
> +  config = mkIf (cfg.newt.enable || cfg.olm.enable) {
> +    assertions =
> +      (map
> +        (pkg: {
> +          assertion = cfg.${pkg}.enable -> cfg.${pkg}.environmentFile != null;

Nope, that's wrong. This will cause either module to fail when being enabled, since the other module is missing it's environment file, even if it isn't enabled.

For example, if you enable newt and set a newt environment file, the module will fail and ask you to set the olm environment file too, even though olm is disabled.

That was one of the last changes I made when the module failed to deploy on my systems.
