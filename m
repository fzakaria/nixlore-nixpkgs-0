From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smiley-sans: use installFonts hook
Date: Wed, 01 Apr 2026 16:00:01 +0000
Message-ID: <505696.rc3023046312@nixpkgs.nixlore.dev>
In-Reply-To: <505696.rc3022153402@nixpkgs.nixlore.dev>
References: <505696@nixpkgs.nixlore.dev> <505696.rc3022153402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505696#discussion_r3023046312
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smiley-sans/package.nix b/pkgs/by-name/sm/smiley-sans/package.nix
> @@ -3,25 +3,20 @@
> [...]
>      stripRoot = false;
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> -    install -Dm644 -t $out/share/fonts/opentype *.otf
> -    install -Dm644 -t $out/share/fonts/truetype *.ttf
> -    install -Dm644 -t $out/share/fonts/woff2 *.woff2

Please add `output` attribute:

```
outputs = [
  "out"
  "webfont"
];
```

https://github.com/pancaek/nixpkgs/blob/18879293e2b7550671bd3eaac9fcc8b24f44e323/pkgs/build-support/setup-hooks/install-fonts.sh#L11-L14

This adds another package `smiley-sans.webfont` containing only .woff2 files.
