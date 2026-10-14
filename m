From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Wed, 14 Oct 2026 07:37:21 +0000
Message-ID: <570621.rc4268015473@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4266763250@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4266763250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4268015473
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -18,25 +25,66 @@ let
> [...]
> +          else if origArgs' ? disabled then
> +            handleDisabledArg origArgs'
> +          else
> +            origArgs';
>          result = f origArgs;
>          overrideWith =
>            if lib.isFunction origArgs then
>              newArgs: lib.extends (lib.toExtension newArgs) origArgs

The edge case is alarming.

`<pkg>.overridePythonAttrs` (200+ in-tree usage is not as hot as `buildPythonPackage` (most Python packages), but is significantly more complex.
I find it sensible to prefer simplicity and correctness over that bit of performance difference.

The micro optimization was originally in a controllable size, but grow complex as soon as I added the `disabled` deprecation.
