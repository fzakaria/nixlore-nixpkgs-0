From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Tue, 02 Sep 2025 19:29:09 +0000
Message-ID: <439255.rc2316975293@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2316739388@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2316739388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2316975293
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
> @@ -59,9 +60,15 @@ let
>            __allowFileset = false;
>          };
>        };
> +
> +  nixosJobs = import (path + "/nixos/release.nix") {
> +    inherit attrNamesOnly;
> +    supportedSystems = if systems == null then [ builtins.currentSystem ] else systems;

When I call `nixos/release.nix` with `--arg supportedSystems '[]'` (which your proposal would result in when evaluating darwin), then `tests = { }`, i.e. I don't even have `nixosJobs.tests.simple` available. I would need to have an `or ...` fallback here. But that also means that if anyone renames or removes this test, CI would silently succeed. So I'd start having conditionals here, depending on the system, whether to throw an error or not.

Gnah...
