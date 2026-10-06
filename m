From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Tue, 06 Oct 2026 00:28:01 +0000
Message-ID: <570621.rc4190280893@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4189827736@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4189827736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4190280893
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -101,30 +101,80 @@ let
> [...]
> +  filterOrigArgs =
> +    f:
> +    f
> +    // {
> +      __functionArgs = f.__functionArgs;
> +      __functor =
> +        _: origArgs:
> +        if lib.isFunction origArgs then

Addressed.
