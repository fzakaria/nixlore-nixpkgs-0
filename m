From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fetchgit: give `leaveDotGit`, `nonConeMode`, and `sparseCheckout` a default value `null`
Date: Mon, 08 Dec 2025 22:12:24 +0000
Message-ID: <462032.rc2600315869@nixpkgs.nixlore.dev>
In-Reply-To: <462032.rc2532000323@nixpkgs.nixlore.dev>
References: <462032@nixpkgs.nixlore.dev> <462032.rc2532000323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462032#discussion_r2600315869
X-GitHub-Login: ShamrockLee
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

@winterqt I'm merging this PR, but feel free to leave a comment here or add the implementation comment in a new PR.
