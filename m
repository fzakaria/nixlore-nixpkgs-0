From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Tue, 07 Jul 2026 17:44:35 +0000
Message-ID: <538143.rc3538535296@nixpkgs.nixlore.dev>
In-Reply-To: <538143.rc3538398002@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev> <538143.rc3538398002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#discussion_r3538535296
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -254,19 +266,17 @@ in
> [...]
> -        { }
> -    );
> +    // genAttrs paths (name: warn msg drv.${name})
> +    // genAttrs (drv.outputs or [ ]) (name: warnOnInstantiate msg drv.${name})
> +    // {
> +      ${if isFunction (drv.overrideAttrs or null) then "overrideAttrs" else null} =
> +        args: warnOnInstantiate msg (drv.overrideAttrs args);
> +    };

Yeah, I think (without measuring anything) that it's going to be in the noise. I actually liked my version on code shortness reasons (the classic golf) rather than performance reasons. I also like the stupid dynamic attr thing a lot even though it's one of the Nix language's oddest little beasties.

What you've got is better than the `mapAttrs` version IMO.
