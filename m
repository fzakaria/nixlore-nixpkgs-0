From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Mon, 19 Oct 2026 21:16:50 +0000
Message-ID: <575385.rc4318960390@nixpkgs.nixlore.dev>
In-Reply-To: <575385.rc4310952093@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev> <575385.rc4310952093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#discussion_r4318960390
X-GitHub-Login: sarahec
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

Done. Makes sense.

re: splitting commits: I split `scipp` as you asked. 

I split the rest somewhat less granularly than yours:
* in the complete rewrite that was kaleido 0.2.0 -> 1.5.0, switching to GitHub meant tests were available, which changed the inputs substantially, so they're committed as a unit. 
* I replaced the ambiguous `modernize` with a split and more descriptive change across the board.
* When a build fix requires multiple changes, they happen together.
