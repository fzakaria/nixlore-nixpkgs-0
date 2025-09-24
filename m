From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 2.0.3-19876
Date: Wed, 24 Sep 2025 07:14:15 +0000
Message-ID: <441982.rc2374702045@nixpkgs.nixlore.dev>
In-Reply-To: <441982.rc2373114109@nixpkgs.nixlore.dev>
References: <441982@nixpkgs.nixlore.dev> <441982.rc2373114109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441982#discussion_r2374702045
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    mkdir -p "$out/bin"
> +    for bindir in bin xbin; do
> +      for binary in "$out/Applications/OrbStack.app/Contents/MacOS/$bindir"/*; do
> +        if [[ -f "$binary" ]]; then
> +          ln -s "$binary" "$out/bin/$(basename "$binary")"
> +        fi
> +      done
> +    done

What do you mean by "hard conditions"? Symlinking every file in bin and xbin makes sense to me, but I'm happy to change it if you can help me understand what you mean.
