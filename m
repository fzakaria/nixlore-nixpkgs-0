From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 22:25:37 +0000
Message-ID: <539853.rc3555193157@nixpkgs.nixlore.dev>
In-Reply-To: <539853.rc3555132419@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.rc3555132419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3555193157
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blis/package.nix b/pkgs/by-name/bl/blis/package.nix
> @@ -36,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
>      python3
>    ];
>  
> +  propagatedNativeBuildInputs = [
> +    checkPhaseThreadLimitHook

> That would duplicate the documentation of the hook, wouldn't it?

I'd only explain what does propagating this hook implies for depent packages (not trivial unless you are familar with `*Propagated` inputs. Here's a suggestion:

```suggestion
    # Limit the amount of threads used by `blis` by every package that uses it natively.
    checkPhaseThreadLimitHook
```

But this is not a blocker. I hope we agree at least the comments near the `.nix` files' arguments should be removed.
