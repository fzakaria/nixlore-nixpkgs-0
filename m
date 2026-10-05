From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 21:35:50 +0000
Message-ID: <570621.rc4189081426@nixpkgs.nixlore.dev>
In-Reply-To: <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4189081426
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -101,30 +101,78 @@ let
> [...]
> +        throw "${
> +          args.name or args.pname or "buildPythonPackage"
> +        }: { disabeld = false; } conflicts with the presence of meta.problems.unsupportedPython"
> +    ) [ "disabled" ];
> +
> +  filterOrigArgs = disabledArgsToMetaProblems;
> +
> +  applyFilterOrigArgs =

Adding yet another merge is non preferable, when this could ideally be inlined into an existing merge.
