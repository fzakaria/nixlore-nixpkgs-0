From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 10 Dec 2025 14:10:02 +0000
Message-ID: <446307.rc2606811895@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2606807743@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2606807743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2606811895
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -524,123 +495,137 @@ in
> [...]
> +      assertions = [
> +        # `cfg.settings.general.api.server` needs to be set up if the user wants
> +        # to pull things from the hub. See:
> +        # https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3533763091
> +        {
> +          assertion =
> +            let
> +              usesHub = config.services.crowdsec.settings.hub != { };

Applied :+1:
