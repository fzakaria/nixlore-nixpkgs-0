From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: replace get_generations with a shell-based approach
Date: Thu, 24 Sep 2026 09:18:07 +0000
Message-ID: <560972.rc4091931547@nixpkgs.nixlore.dev>
In-Reply-To: <560972.patch.76478e4db217@nixpkgs.nixlore.dev>
References: <560972@nixpkgs.nixlore.dev> <560972.patch.76478e4db217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560972#discussion_r4091931547
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/get_generations.sh b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/get_generations.sh
> @@ -0,0 +1,57 @@
> [...]
> +  btime="$1"
> +  ctime="$2"
> +
> +  if [ "$btime" -ne 0 ]; then
> +    creation_time="$btime"
> +  else
> +    creation_time="$ctime"
> +  fi

```suggestion
  creation_time="$(stat -c '%Y' "$path")" || continue
```

I think we should just use the creation time of the link without following the symlink, then we are immune to nix-optimise-store or anything else modifying the store path underneath. The link is also what really defines the generation, more so than the store path.

The `|| continue` is just to make sure we don't return an empty time in case the link got deleted concurrently behind our back.
