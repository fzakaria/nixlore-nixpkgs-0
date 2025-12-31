From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 12:12:28 +0000
Message-ID: <475183.rc2655314565@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.340274bddbcf@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.340274bddbcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655314565
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -1,165 +1,60 @@
> [...]
> +        fsnotifier = _idea-oss.fsnotifier;
>        }
> +      // extras
>      );
>  
> +  # Common build overrides, fixes, etc.
> +  # TODO: These should eventually be moved outside of this file
> +  pyCharmCommonOverrides = (

How about a `pycharm-overrides.nix` file with a:

> TODO: integrate into `pycharm.nix` once `pycharm-community.nix` is dropped?

Or will it also apply to `pycharm-oss.nix` even then?

Either way, I agree it makes more sense for the pycharm package files to import this themselves from a shared location, rather than have it passed in via package args.

An alternative would be for pycharm to define `passthru.common-overrides`. The others can then access it as `jetbrains.pycharm.common-overrides`. Pros: you don't need a loose file, cons: you need to add an internal passthru attr.
