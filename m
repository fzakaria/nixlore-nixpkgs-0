From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nixfmt from update scripts' shebangs
Date: Sat, 16 Aug 2025 13:27:14 +0000
Message-ID: <433588.rc2280430480@nixpkgs.nixlore.dev>
In-Reply-To: <433588.rc2276602604@nixpkgs.nixlore.dev>
References: <433588@nixpkgs.nixlore.dev> <433588.rc2276602604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433588#discussion_r2280430480
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused nixfmt
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused

It seems better to be explicit about the dependencies.  If the dependency is missing, it'll do a bunch of time consuming work and then fail without telling the user what they did wrong.  Also if they happen to have the wrong `treefmt`/`nixfmt` in PATH already, it'll do something bad without failing.
