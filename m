From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: warn about deprecated activation scripts
Date: Thu, 10 Dec 2026 15:28:40 +0000
Message-ID: <557322.rc4874781472@nixpkgs.nixlore.dev>
In-Reply-To: <557322.rc3880860881@nixpkgs.nixlore.dev>
References: <557322@nixpkgs.nixlore.dev> <557322.rc3880860881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557322#discussion_r4874781472
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/restrict-activation-scripts.nix b/nixos/modules/system/activation/restrict-activation-scripts.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +{
> +  meta.maintainers = with lib.maintainers; [ rvdp ];
> +
> +  config = {
> +    warnings = lib.optional (offenders != [ ]) ''
> +      Activation scripts are deprecated and will be removed soon.
> +      See https://github.com/NixOS/nixpkgs/issues/475305 for alternatives.

It took me some time to get back to this, but this is done now.
It would also be a good time to merge this, I think, 6 months before it would get to a stable release. This gives out-of-tree projects time to migrate away.
