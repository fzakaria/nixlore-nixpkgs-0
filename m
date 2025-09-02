From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Tue, 02 Sep 2025 18:01:27 +0000
Message-ID: <439255.rc2316798044@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2316739388@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2316739388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2316798044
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

I'd have to special case this somewhere... which goes against all the cleanup that I did before. I would like to have as little special cases as possible. The single nixos test takes 5 seconds to evaluate for me on a cold start. In the bigger eval, it's probably around 3. We are going to do this on x86_64-linux anyway - which is by far the longest eval job. The darwin jobs take something on the scale of 30 seconds less time, because they have far fewer packages.

Thus, it doesn't matter whether it runs on darwin as well - the overall Eval time is given by x86_64-linux.
