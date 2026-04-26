From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Sun, 26 Apr 2026 07:58:37 +0000
Message-ID: <491081.rc3143179818@nixpkgs.nixlore.dev>
In-Reply-To: <491081.patch.a120c9144abc@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.patch.a120c9144abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r3143179818
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaspr_cli/update.nix b/pkgs/by-name/ja/jaspr_cli/update.nix
> @@ -0,0 +1,64 @@
> [...]
> +  yq-go,
> +  dart,
> +  nix,
> +}:
> +let
> +  name = "update-jaspr_cli";
> +  packageName = "jaspr_cli";
> +  packageDir = toString ./.;

IMO This is only used once to reduce the amount of code it would be good to [move name into `writeShellScript and use writeShellScript`](https://github.com/NixOS/nixpkgs/pull/491081#discussion_r3143201527).
You can also use `jaspr_cli.pname` instead of declaring a separate `packageName` variable inside of `pname="''${UPDATE_NIX_PNAME:-${packageName}}"` to avoid deduplication.  With the packageDir since you are only using this once you could move it directly like: `${toString ./.}` so you can remove this let block and reduce the amount of code to review/maintain in future.
