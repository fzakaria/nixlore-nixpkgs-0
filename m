From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixfmt:_1.1.0_=E2=86=92_1.2.0?=
Date: Fri, 09 Jan 2026 11:30:31 +0000
Message-ID: <478361.rc2675842106@nixpkgs.nixlore.dev>
In-Reply-To: <478361.patch.9739a232e562@nixpkgs.nixlore.dev>
References: <478361@nixpkgs.nixlore.dev> <478361.patch.9739a232e562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478361#discussion_r2675842106
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt/update.sh b/pkgs/by-name/ni/nixfmt/update.sh
> @@ -24,4 +24,7 @@ cabal2nix --jailbreak \
>    "https://github.com/nixos/nixfmt/archive/${release_tag}.tar.gz" \
>    >> "$derivation_file"
>  
> +env --chdir=$script_dir/../../../../ \
> +  nix-shell --run "treefmt $derivation_file"

We can tell nix-shell which file to evaluate, no need to actually `cd` 🙂 

```suggestion
nix-shell "$script_dir/../../../../" \
  --run "treefmt $derivation_file"
```
