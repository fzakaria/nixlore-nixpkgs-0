From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julec.hook: init
Date: Wed, 22 Oct 2025 14:06:38 +0000
Message-ID: <452762.rc2452229864@nixpkgs.nixlore.dev>
In-Reply-To: <452762.patch.155bcc68661d@nixpkgs.nixlore.dev>
References: <452762@nixpkgs.nixlore.dev> <452762.patch.155bcc68661d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452762#discussion_r2452229864
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/julec/package.nix b/pkgs/by-name/ju/julec/package.nix
> @@ -93,6 +94,12 @@ clangStdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru = {
> +    # see doc/hooks/julec.section.md
> +    hook = callPackage ./hook.nix { };
> +    tests.setupHooks = callPackage ./test { };

We should flow the final package through, so the test will activate appropriately on overrides of this package also.

```suggestion
    hook = callPackage ./hook.nix { julec = finalAttrs.finalPackage; };
    tests.setupHooks = callPackage ./test { julec = finalAttrs.finalPackage; };
```

And maybe rename the test from `setupHooks` to `example` or `hello-jule` as that's what's being built.
