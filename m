From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgn-extract: init at 25-01
Date: Thu, 22 Jan 2026 13:54:40 +0000
Message-ID: <472820.rc2717021915@nixpkgs.nixlore.dev>
In-Reply-To: <472820.patch.5846208d7d34@nixpkgs.nixlore.dev>
References: <472820@nixpkgs.nixlore.dev> <472820.patch.5846208d7d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472820#discussion_r2717021915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgn-extract/package.nix b/pkgs/by-name/pg/pgn-extract/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 -t $out/bin pgn-extract
> +    install -Dm444 -t $out/share eco.pgn
> +    install -Dm444 pgn-extract.man $out/share/man/man1/pgn-extract.1

```suggestion
    mv pgn-extract.man pgn-extract.1
    installManPage pgn-extract.1
```
