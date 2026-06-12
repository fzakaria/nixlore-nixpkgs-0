From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 18:22:34 +0000
Message-ID: <530947.rc3405431950@nixpkgs.nixlore.dev>
In-Reply-To: <530947.rc3401372301@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.rc3401372301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3405431950
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -28,15 +28,17 @@ let
> [...]
> +      nixpkgs-reviewFull
> +      # Command-line utility for working with GitHub
> +      # Used by nixpkgs-review to fetch eval results
> +      gh
> +      # treefmt wrapper
> +      fmt.pkg
> +    ]
> +    ++ fmt.runtimeInputs;

Ideally, `treefmt.withConfig` stays simple to avoid bloating nixpkgs and avoid stepping on treefmt-nix's toes.

`runtimeInputs` exists mostly for users who don't want to use `getExe`. I don't see a reason to attempt to extract actual exes from users' `settings` just for use in shells.

In nixpkgs, I think exposing actual formatter exes via the shell is a mistake, we should only need to expose `treefmt`. Else, we risk encouraging users to use individual formatters, without our configured options, and without other formatters that may also be relevant to the file being formatted.
