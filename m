From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gren: 0.6.1 -> 0.6.2
Date: Tue, 05 Aug 2025 09:47:57 +0000
Message-ID: <431013.rc2253777226@nixpkgs.nixlore.dev>
In-Reply-To: <431013.patch.6d49ba185f01@nixpkgs.nixlore.dev>
References: <431013@nixpkgs.nixlore.dev> <431013.patch.6d49ba185f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431013#discussion_r2253777226
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gren/update.sh b/pkgs/by-name/gr/gren/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style
> +#!nix-shell -i bash -p cabal2nix curl jq nix-update

```suggestion
#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style nix-update
```
It was better this way.

Another solution would be this:

```suggestion
#!nix-shell -I nixpkgs=./. -i bash -p cabal2nix curl jq nixfmt nix-update
```
This will use the `nixfmt`that is currently defined in nixpkgs at the time of running the script.

Though this means that the update script needs to be run from the repo root (so you can't cd into the directory)
