From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Tue, 02 Sep 2025 17:32:00 +0000
Message-ID: <439255.rc2316739388@nixpkgs.nixlore.dev>
In-Reply-To: <439255.patch.e3f583c5bf44@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.patch.e3f583c5bf44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2316739388
X-GitHub-Login: emilazy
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

Not sure if there is a point to evaluating/building NixOS tests on Darwin – it is the same NixOS systems, just with the test driver running on Darwin, and that configuration is not built by Hydra. I suppose catching eval regressions there has some value, but I’d likely err on the side of saving the system evals.
