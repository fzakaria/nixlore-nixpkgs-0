From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Mon, 01 Sep 2025 15:50:29 +0000
Message-ID: <436779.rc2314268597@nixpkgs.nixlore.dev>
In-Reply-To: <436779.rc2314243701@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev> <436779.rc2314243701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#discussion_r2314268597
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
> @@ -57,7 +58,7 @@ let
>                };
>              }
>              {
> -              cond = args ? sha256;
> +              cond = args ? hash; # simulate old behavior, will always short-circuit here

> This does not simulate the old behavior: as you wrote, the condition is always true. I fear that you are changing the behavior, which is not the purpose of this PR.

please correct me if i'm wrong here, in the original implementation, `sha256 ? null,` is in `args`, i'm pretty sure this will cause `args ? sha256` to be true all the time?

> That CI failure might be related:
https://github.com/rocq-community/coq-nix-toolbox/actions/runs/17381908457/job/49341115350#step:8:49

thx, i'll convert this pr back to draft mode to some more testing before asking you to test again
