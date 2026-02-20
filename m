From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Fri, 20 Feb 2026 00:25:48 +0000
Message-ID: <489388.rc2830783900@nixpkgs.nixlore.dev>
In-Reply-To: <489388.r3829196773@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev> <489388.r3829196773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#discussion_r2830783900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdarr-server/package.nix b/pkgs/by-name/td/tdarr-server/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +      for size in 192 512; do
> +        if [ -f $out/share/tdarr-server/public/logo''${size}.png ]; then
> +          install -Dm644 $out/share/tdarr-server/public/logo''${size}.png \
> +            $out/share/icons/hicolor/''${size}x''${size}/apps/tdarr-server.png
> +        fi
> +      done
> +    fi
> +  '';

```suggestion
    # Install icons from the copied source files
  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
    for size in 192 512; do
      if [ -f $out/share/tdarr-server/public/logo''${size}.png ]; then
        install -Dm644 $out/share/tdarr-server/public/logo''${size}.png \
          $out/share/icons/hicolor/''${size}x''${size}/apps/tdarr-server.png
      fi
    done
  '';
```
