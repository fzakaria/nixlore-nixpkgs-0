From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Fri, 20 Feb 2026 00:24:55 +0000
Message-ID: <489388.rc2830780477@nixpkgs.nixlore.dev>
In-Reply-To: <489388.r3829196773@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev> <489388.r3829196773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#discussion_r2830780477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdarr-server/package.nix b/pkgs/by-name/td/tdarr-server/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +          install -Dm644 $out/share/tdarr-server/public/logo''${size}.png \
> +            $out/share/icons/hicolor/''${size}x''${size}/apps/tdarr-server.png
> +        fi
> +      done
> +    fi
> +  '';
> +
> +  desktopItems = lib.optionals (stdenv.isLinux && stdenv.hostPlatform.system != "aarch64-linux") [

```suggestion
  desktopItems = lib.optionals stdenv.isLinux [
```
Why should aarch64 not have that?
