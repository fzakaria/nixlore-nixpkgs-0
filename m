From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrador: init at 0-unstable-2026-01-05
Date: Tue, 06 Jan 2026 13:34:50 +0000
Message-ID: <477199.rc2664947416@nixpkgs.nixlore.dev>
In-Reply-To: <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
References: <477199@nixpkgs.nixlore.dev> <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477199#discussion_r2664947416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labrador/package.nix b/pkgs/by-name/la/labrador/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +
> +    # Install binary (name differs on macOS)
> +    mkdir -p $out/bin
> +    if [ -f labrador ]; then
> +      cp labrador $out/bin/
> +    elif [ -f Labrador ]; then
> +      cp Labrador $out/bin/labrador
> +    fi

```suggestion
    mkdir -p $out/bin
  '' if stdenv.hostPlatform.isDarwin ''
    cp Labrador $out/bin/labrador
  '' else ''
    cp labrador $out/bin/
  '' + ''
```
If by some strange behavior neither matches, we would not install anything. Since we know the condition beforehand, we should absolutely use that.
