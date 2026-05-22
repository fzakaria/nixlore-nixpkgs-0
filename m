From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] critiq: init at 1.12.6
Date: Fri, 22 May 2026 23:18:06 +0000
Message-ID: <501812.rc3291595146@nixpkgs.nixlore.dev>
In-Reply-To: <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
References: <501812@nixpkgs.nixlore.dev> <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501812#discussion_r3291595146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/critiq/package.nix b/pkgs/by-name/cr/critiq/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    mv $out/usr/share $out
> +    rmdir $out/usr
> +    makeWrapper $out/opt/Critiq/critiq $out/bin/critiq \
> +      --prefix PATH : $PATH
> +  ''
> +  + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
> +    mkdir --parents "$out"/Applications
> +    cp --recursive . "$out"/Applications/Critiq.app

```suggestion
    mkdir -p "$out"/Applications
    cp -r . "$out"/Applications/Critiq.app
```
