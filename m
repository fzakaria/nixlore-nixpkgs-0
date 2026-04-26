From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overridePythonAttrs: support extension-style `newArgs` (`finalAttrs: previousArgs: { }`)
Date: Sun, 26 Apr 2026 12:20:27 +0000
Message-ID: <479258.rc3143463244@nixpkgs.nixlore.dev>
In-Reply-To: <479258.patch.e7eb6868d56c@nixpkgs.nixlore.dev>
References: <479258@nixpkgs.nixlore.dev> <479258.patch.e7eb6868d56c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479258#discussion_r3143463244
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

Is there an open issue to track that discusses this?
