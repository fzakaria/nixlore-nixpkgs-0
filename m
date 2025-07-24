From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: init at 0.0.42
Date: Thu, 24 Jul 2025 16:15:18 +0000
Message-ID: <426985.rc2228966843@nixpkgs.nixlore.dev>
In-Reply-To: <426985.patch.036b6bcfb0e6@nixpkgs.nixlore.dev>
References: <426985@nixpkgs.nixlore.dev> <426985.patch.036b6bcfb0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426985#discussion_r2228966843
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/share/icons/hicolor/1024x1024
> +    cp -a build/icon.png $out/share/icons/hicolor/1024x1024/solidtime-desktop.png
> +    cp -a . $out/share/solidtime-desktop
> +
> +    makeWrapper ${lib.getExe electron} $out/bin/solidtime-desktop \
> +      --add-flags $out/opt/solidtime-desktop

```suggestion
      --add-flags $out/share/solidtime-desktop
```
