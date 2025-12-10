From: "AmethystNightshade" <AmethystNightshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 10 Dec 2025 14:08:49 +0000
Message-ID: <446307.rc2606807743@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2606807743
X-GitHub-Login: AmethystNightshade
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

actually should be:
`usesHub = cfg.hub != { };`
The .settings the issue all along. the `cfg.` shortening does work
