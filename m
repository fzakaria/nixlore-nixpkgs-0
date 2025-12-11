From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: simplify overrideStdenvCompat and add nested-override support
Date: Thu, 11 Dec 2025 04:11:45 +0000
Message-ID: <455764.rc2609058986@nixpkgs.nixlore.dev>
In-Reply-To: <455764.rc2608395226@nixpkgs.nixlore.dev>
References: <455764@nixpkgs.nixlore.dev> <455764.rc2608395226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455764#discussion_r2609058986
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -42,25 +42,30 @@ let
> [...]
> -        f args
> -    ) (removeAttrs (lib.functionArgs f) [ "stdenv" ])
> -    // {
> -      # Intentionally drop the effect of overrideStdenvCompat when calling `buildPython*.override`.
> -      inherit (f) override;
> -    };
> +    lib.fix (
> +      result:

> `result = fResult args`

Oops!

> Other names could be `fWrapped` or `f'`?

`fSelf`, `fWrapped`, and `f'` all make sense.
