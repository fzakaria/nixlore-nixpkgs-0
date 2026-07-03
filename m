From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Fri, 03 Jul 2026 15:58:49 +0000
Message-ID: <538143.rc3520902468@nixpkgs.nixlore.dev>
In-Reply-To: <538143.patch.45b1d86440bf@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev> <538143.patch.45b1d86440bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#discussion_r3520902468
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -254,19 +266,14 @@ in
> [...]
> -    // (
> -      if drv ? overrideAttrs && builtins.isFunction drv.overrideAttrs then
> -        { overrideAttrs = x: lib.derivations.warnOnInstantiate msg (drv.overrideAttrs x); }
> -      else
> -        { }
> -    );
> +    // genAttrs paths (name: warn msg drv.${name})
> +    // genAttrs outputs (name: warnOnInstantiate msg drv.${name})

Since `paths` is defined as a map over `outputs`, what if instead of using `genAttrs`, we used `listToAttrs (concatMap` on each output?
