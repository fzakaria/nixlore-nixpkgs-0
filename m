From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tofi-emoji: add tofi-emoji package
Date: Wed, 22 Apr 2026 18:34:21 +0000
Message-ID: <452873.rc3126129770@nixpkgs.nixlore.dev>
In-Reply-To: <452873.patch.27d7fb782a03@nixpkgs.nixlore.dev>
References: <452873@nixpkgs.nixlore.dev> <452873.patch.27d7fb782a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452873#discussion_r3126129770
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tofi-emoji/package.nix b/pkgs/by-name/to/tofi-emoji/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      --replace-fail 'wl-copy' '${wl-clipboard}/bin/wl-copy' \
> +      --replace-fail 'wtype' '${wtype}/bin/wtype' \
> +      --replace-fail 'cut ' '${coreutils}/bin/cut ' \
> +      --replace-fail 'sed ' '${gnused}/bin/sed ' \
> +      --replace-fail 'TOFI_EMOJI_CACHE_HELPER:-tofi-emoji-cache' 'TOFI_EMOJI_CACHE_HELPER:-$out/bin/tofi-emoji-cache'
> +
> +    substituteInPlace scripts/build-emoji-cache \
> +      --replace-fail 'gawk' '${gawk}/bin/gawk' \

```suggestion
      --replace-fail 'tofi ' '${lib.getExe tofi} ' \
      --replace-fail 'wl-copy' '${lib.getExe' wl-clipboard "wl-copy"}' \
      --replace-fail 'wtype' '${lib.getExe wtype}' \
      --replace-fail 'cut ' '${lib.getExe' coreutils "cut"} ' \
      --replace-fail 'sed ' '${lib.getExe' gnused "sed"} ' \
      --replace-fail 'TOFI_EMOJI_CACHE_HELPER:-tofi-emoji-cache' 'TOFI_EMOJI_CACHE_HELPER:-$out/bin/tofi-emoji-cache'

    substituteInPlace scripts/build-emoji-cache \
      --replace-fail 'gawk' '${lib.getExe gawk}' \
```
