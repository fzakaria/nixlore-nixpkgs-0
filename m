From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spitbol: init at 4.0f
Date: Sat, 11 Apr 2026 15:25:41 +0000
Message-ID: <508853.rc3068208475@nixpkgs.nixlore.dev>
In-Reply-To: <508853.patch.9e14d07c2385@nixpkgs.nixlore.dev>
References: <508853@nixpkgs.nixlore.dev> <508853.patch.9e14d07c2385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508853#discussion_r3068208475
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spitbol/package.nix b/pkgs/by-name/sp/spitbol/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    make BASEBOL=./bootsbl spitbol
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 sbl $out/bin/spitbol
> +    install -Dm644 spitbol.1 $out/share/man/man1/spitbol.1

```suggestion
    installManPage spitbol.1
```
