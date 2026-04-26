From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-monochrome-emoji: use installFonts, rootDir
Date: Sun, 26 Apr 2026 19:58:08 +0000
Message-ID: <513776.rc3144075039@nixpkgs.nixlore.dev>
In-Reply-To: <513776.patch.3dbe27922b7b@nixpkgs.nixlore.dev>
References: <513776@nixpkgs.nixlore.dev> <513776.patch.3dbe27922b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513776#discussion_r3144075039
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix b/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
> @@ -17,13 +18,12 @@ stdenvNoCC.mkDerivation {
> [...]
>  
> -    install -m444 -Dt $out/share/fonts/noto ofl/notoemoji/*.ttf
> -    ${rename}/bin/rename 's/\[.*\]//' $out/share/fonts/noto/*
> +  nativeBuildInputs = [ installFonts ];
>  
> -    runHook postInstall
> +  postFixup = ''
> +    ${rename}/bin/rename 's/\[.*\]//' $out/share/fonts/truetype/*

```suggestion
    ${lib.getExe rename} 's/\[.*\]//' $out/share/fonts/truetype/*
```
