From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemmo-installer: drop, pokemmo: init at 32920
Date: Sun, 23 Aug 2026 03:53:52 +0000
Message-ID: <554418.rc3837650970@nixpkgs.nixlore.dev>
In-Reply-To: <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev> <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418#discussion_r3837650970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemmo/package.nix b/pkgs/by-name/po/pokemmo/package.nix
> @@ -0,0 +1,208 @@
> [...]
> +            '';
> +          in
> +          ''
> +            runHook preInstall
> +
> +            install -D \
> +              bin/linux/${if stdenvNoCC.hostPlatform.isAarch64 then "arm64" else "x64"}/* \
> +              --target-directory="$out"/bin

```suggestion
            install -D --target-directory="$out"/bin \
              bin/linux/${if stdenvNoCC.hostPlatform.isAarch64 then "arm64" else "x64"}/*
```
