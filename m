From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandexmusic: init at 5.67.0
Date: Thu, 11 Sep 2025 06:08:56 +0000
Message-ID: <441840.rc2338752284@nixpkgs.nixlore.dev>
In-Reply-To: <441840.patch.735e01cbccb4@nixpkgs.nixlore.dev>
References: <441840@nixpkgs.nixlore.dev> <441840.patch.735e01cbccb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441840#discussion_r2338752284
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandexmusic/package.nix b/pkgs/by-name/ya/yandexmusic/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    runHook postUnpack
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r "./opt/Яндекс Музыка" $out/bin

```suggestion
    mkdir -p $out/libexec $out/bin
    cp -r "./opt/Яндекс Музыка" $out/libexec/yandexmusic
    ln -s $out/libexec/yandexmusic/yandexmusic $out/bin/yandexmusic
```
