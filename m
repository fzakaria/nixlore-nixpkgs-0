From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 21:03:43 +0000
Message-ID: <434501.rc2281020176@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280939742@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280939742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2281020176
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -3,13 +3,9 @@
> [...]
> -  # Enable recursion into attribute sets that nix-env normally doesn't look into
> -  # so that we can get a more complete picture of the available packages for the
> -  # purposes of the index.
> +  # Remove Packages sets that we don't want to have appear on search.nixos.org and the index.
>    packageOverrides =
> -    super:
> -    with super;
> -    lib.mapAttrs (_: set: recurseIntoAttrs set) {

Also, seems like lix is way faster with `NIX_STATE_DIR=$TMPDIR NIX_PATH= time nix-env -f ../.. -qa --meta --json --show-trace --arg config 'import ./pkgs/top-level/packages-config.nix' > packages.json` which gets used to generate the index for search.nixos.org.

On nix (Nix) 2.28.4: `370.68user 45.55system 7:00.56elapsed 98%CPU (0avgtext+0avgdata 8870956maxresident)k
0inputs+792480outputs (0major+2326175minor)pagefaults 0swaps`
On nix (Lix, like Nix) 2.91.3: `28.24user 4.69system 0:33.22elapsed 99%CPU (0avgtext+0avgdata 8969504maxresident)k
0inputs+803856outputs (0major+2353707minor)pagefaults 0swaps
`
