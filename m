From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Tue, 13 Oct 2026 12:12:03 +0000
Message-ID: <570621.rc4258447769@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4258274863@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4258274863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4258447769
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -18,10 +24,21 @@ let
> [...]
> -      origArgs:
> +      origArgs':
>        let
> +        origArgs =
> +          if isFunction origArgs' then
> +            finalAttrs:
> +            let
> +              previousArgs = origArgs' finalAttrs;

That one is handled by the `overrideWith` below.

`origArgs'` will become an unfixed set if `<pkg>.overridePythonAttrs` takes an extension, but we are safe as we check if `origArgs'` is function each time `makeOverridablePythonPacakge` takes it.
