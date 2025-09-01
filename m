From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Mon, 01 Sep 2025 15:38:09 +0000
Message-ID: <436779.rc2314248261@nixpkgs.nixlore.dev>
In-Reply-To: <436779.rc2314243701@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev> <436779.rc2314243701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#discussion_r2314248261
X-GitHub-Login: vbgl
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

That CI failure might be related:
https://github.com/rocq-community/coq-nix-toolbox/actions/runs/17381908457/job/49341115350#step:8:49
