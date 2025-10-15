From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 2.0.3-19876
Date: Wed, 15 Oct 2025 21:06:07 +0000
Message-ID: <441982.rc2433944048@nixpkgs.nixlore.dev>
In-Reply-To: <441982.patch.51785d8f0c33@nixpkgs.nixlore.dev>
References: <441982@nixpkgs.nixlore.dev> <441982.patch.51785d8f0c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441982#discussion_r2433944048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    mkdir -p "$out/bin"
> +    for bindir in bin xbin; do
> +      for binary in "$out/Applications/OrbStack.app/Contents/MacOS/$bindir"/*; do
> +        if [[ -f "$binary" ]]; then
> +          ln -s "$binary" "$out/bin/$(basename "$binary")"
> +        fi
> +      done
> +    done

```suggestion
    for binary in "$out"/Applications/OrbStack.app/Contents/MacOS/{bin,xbin}/*; do
      ln -s "$binary" "$out/bin/$(basename "$binary")"
    done
```
How about this simpler variant?
