From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jotty: init at 2.5.0
Date: Fri, 13 Nov 2026 01:33:17 +0000
Message-ID: <585998.rc4558635291@nixpkgs.nixlore.dev>
In-Reply-To: <585998.patch.da0bb13d23ac@nixpkgs.nixlore.dev>
References: <585998@nixpkgs.nixlore.dev> <585998.patch.da0bb13d23ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585998#discussion_r4558635291
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jotty/package.nix b/pkgs/by-name/jo/jotty/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    install -Dm644 extra/jotty.desktop -t $out/share/applications
> +    install -Dm644 extra/jotty.svg -t $out/share/icons/hicolor/scalable/apps
> +
> +    mkdir -p $terminfo/share/terminfo
> +    tic -x -o $terminfo/share/terminfo extra/jotty.terminfo
> +    ln -s $terminfo/share/terminfo $out/share/terminfo
> +    mkdir -p $out/nix-support
> +    echo "$terminfo" >> $out/nix-support/propagated-user-env-packages

```suggestion
```
See this [comment](https://github.com/NixOS/nixpkgs/pull/585998#discussion_r4558639790) for reasoning.
