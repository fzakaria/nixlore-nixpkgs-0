From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Mon, 19 Oct 2026 06:36:37 +0000
Message-ID: <575385.rc4310952093@nixpkgs.nixlore.dev>
In-Reply-To: <575385.r5567627524@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev> <575385.r5567627524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#discussion_r4310952093
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
> @@ -36,16 +36,27 @@
> [...]
>    hypothesis,
>  }:
> -
> -buildPythonPackage rec {
> +let
> +  # pybind11 3.1.0 changed overload resolution such that
> +  # python ints reach float64 operator overloads, breaking int-scalar
> +  # arithmetic (adopting 3.1 needs its own PR).

Don't repeat upstream's comments, link to them, to avoid code duplication over repositories. This comment's details are too technical and are out of scope for this PR.


```suggestion
  # https://github.com/scipp/scipp/blob/v26.9.0/pyproject.toml#L7-L10
```
