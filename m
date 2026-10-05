From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 23:04:58 +0000
Message-ID: <570621.rc4189777075@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4189723591@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4189723591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4189777075
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -101,30 +101,80 @@ let
> [...]
> +        unsupportedPython = { };
> +      };
> +    in
> +    args:
> +    let
> +      argsWithoutDisabled = removeAttrs args [ "disabled" ];
> +    in
> +    if args ? disabled -> args.disabled == args ? meta.problems.unsupportedPython then

Applied. TIL.
