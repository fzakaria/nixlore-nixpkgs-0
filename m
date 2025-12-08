From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Mon, 08 Dec 2025 15:48:09 +0000
Message-ID: <461699.rc2599136817@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2599136817
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/wrapper.nix b/pkgs/games/cataclysm-dda/wrapper.nix
> @@ -1,50 +1,33 @@
> [...]
> -      fi
> -      if [ -x $out/bin/cataclysm-tiles ]; then
> -          wrapProgram $out/bin/cataclysm-tiles \
> -              --add-flags "--datadir $out/share/cataclysm-dda/"
> -      fi
> +  postBuild = ''
> +    wrapProgram "$out/bin/${unwrapped.meta.mainProgram}" \
> +      --add-flags "--basepath" "$out"

```suggestion
      --add-flags "--basepath $out"
```

Builds fail with how this appears now
