From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmux: init at 0.60.0
Date: Sat, 28 Mar 2026 08:51:44 +0000
Message-ID: <493537.rc3004528946@nixpkgs.nixlore.dev>
In-Reply-To: <493537.patch.32340a852240@nixpkgs.nixlore.dev>
References: <493537@nixpkgs.nixlore.dev> <493537.patch.32340a852240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493537#discussion_r3004528946
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmux/package.nix b/pkgs/by-name/cm/cmux/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications
> +    cp -r *.app $out/Applications

cmux bundles ghostty terminfo entries (`ghostty`, `xterm-ghostty`) at `Contents/Resources/terminfo/`. Consider installing them to `$out/share/terminfo/` so programs can find the terminal capabilities:

```suggestion
    mkdir -p $out/Applications
    cp -r *.app $out/Applications

    mkdir -p $out/share/terminfo
    cp -r cmux.app/Contents/Resources/terminfo/* $out/share/terminfo/
```
