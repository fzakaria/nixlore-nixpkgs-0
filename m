From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fetchgit: give `leaveDotGit`, `nonConeMode`, and `sparseCheckout` a default value `null`
Date: Sun, 16 Nov 2025 14:41:37 +0000
Message-ID: <462032.rc2532000323@nixpkgs.nixlore.dev>
In-Reply-To: <462032.patch.ea1e4d73d84b@nixpkgs.nixlore.dev>
References: <462032@nixpkgs.nixlore.dev> <462032.patch.ea1e4d73d84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462032#discussion_r2532000323
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -154,14 +150,15 @@ lib.makeOverridable (
> [...]
>              outputHashMode = "recursive";
>  
> -            # git-sparse-checkout(1) says:
> -            # > When the --stdin option is provided, the directories or patterns are read
> -            # > from standard in as a newline-delimited list instead of from the arguments.
> -            sparseCheckout = builtins.concatStringsSep "\n" sparseCheckout;
> +            sparseCheckout =
> +              assert nonConeMode -> (sparseCheckout != [ ]);

Would it be better to use `assertMsg` or `throwIfNot` (my preference) to print a user-facing error? Or is it enough that this LoC will show up in the stacktrace?
