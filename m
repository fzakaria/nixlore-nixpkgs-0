From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overridePythonAttrs: support extension-style `newArgs` (`finalAttrs: previousArgs: { }`)
Date: Mon, 27 Apr 2026 15:14:45 +0000
Message-ID: <479258.rc3148332240@nixpkgs.nixlore.dev>
In-Reply-To: <479258.rc3143463244@nixpkgs.nixlore.dev>
References: <479258@nixpkgs.nixlore.dev> <479258.rc3143463244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479258#discussion_r3148332240
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -24,10 +24,24 @@ let
>        let
>          result = f origArgs;
>          overrideWith =
> +          # Preserve the plain arguments whenever possible,
> +          # as `overrideStdenvCompat` works more reliably with `args.stdenv`
> +          # than `result.__stdenvPythonCompat`.
> +          # TODO(@ShamrockLee): After `overrideStdenvCompat` is fully deprecated,

> Issue #379602 tracks the overall progress of the `finalAttrs` and `overrideAttrs` adoption of `buildPythonPackage`.

I thought it'd be nice to link that issue in the comment, but I guess people who might encounter this comment will be aware of #379602 .

> Should we create a specific (sub) issue to track `overrideStdenvCompat`?

That's your decision to make, I'm not in a position to judge - I can only make small and humble suggestions based on my experience but I'm not strongly familiar in this part of the Nixpkgs code.
