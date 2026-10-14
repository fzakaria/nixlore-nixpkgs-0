From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Wed, 14 Oct 2026 14:59:08 +0000
Message-ID: <570621.rc4272471582@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4266763250@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4266763250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4272471582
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

Adopted. Please take a look!
