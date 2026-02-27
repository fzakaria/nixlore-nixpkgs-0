From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Fri, 27 Feb 2026 12:21:18 +0000
Message-ID: <491086.rc2864083299@nixpkgs.nixlore.dev>
In-Reply-To: <491086.patch.888f99c271da@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.patch.888f99c271da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2864083299
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/update.nix b/pkgs/by-name/pa/pana/update.nix
> @@ -0,0 +1,58 @@
> [...]
> +      package_dir=$(nix eval --raw --file . "$pname.meta.position" --apply 'pos: builtins.dirOf (builtins.head (builtins.split ":" pos))');
> +
> +      tmp_dir=$(mktemp -d)
> +      trap 'rm -rf "$tmp_dir"' EXIT
> +
> +      src=$(nix-build --no-link . -A "$pname.src")
> +
> +      cp -r "$src/"* "$tmp_dir/"

```suggestion
      cp -r "$src" "$tmp_dir"
```

Non-blocking: this is just a nitpick.
