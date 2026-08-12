From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Wed, 12 Aug 2026 08:13:38 +0000
Message-ID: <549947.rc3764688000@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752155758@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752155758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3764688000
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -7,7 +7,110 @@
> [...]
> +      type = lib.types.package;
> +      defaultText = lib.literalExpression "pkgs.llama-cpp";
> +      description = ''
> +        The llama-cpp package to use.
> +      '';
> +    };
> +
> +    ctxSize = lib.mkOption {

well related to my other reply you'd just do `model.settings.ctx-size` because that's the relevant key for the flag which is used by the llama.cpp ini config.

I'll occasionally check in on this PR as commits are pushed and replies come in but once it's settled for the next review feel free to directly @ me in a new comment on the main PR :)
