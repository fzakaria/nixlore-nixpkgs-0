From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 22:51:33 +0000
Message-ID: <570621.rc4189686397@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4189086336@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4189086336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4189686397
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -101,30 +101,78 @@ let
> [...]
> +    removeAttrs (
> +      if args ? disabled -> args.disabled == args ? meta.problems.unsupportedPython then
> +        args
> +      else if args.disabled then
> +        args
> +        // {
> +          meta = args.meta or { } // {
> +            problems = args.meta.problems or { } // {

Applied.
