From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {d2, tala}: init and add support for tala layout engine
Date: Wed, 19 Aug 2026 19:31:23 +0000
Message-ID: <532664.rc3816110635@nixpkgs.nixlore.dev>
In-Reply-To: <532664.patch.166bbc8407de@nixpkgs.nixlore.dev>
References: <532664@nixpkgs.nixlore.dev> <532664.patch.166bbc8407de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532664#discussion_r3816110635
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tala/package.nix b/pkgs/by-name/ta/tala/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  unpackPhase = ''
> +    tar xf $src --strip-components=1 --exclude='._*'
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 bin/d2plugin-tala -t $out/bin/

nit:
```suggestion
    installBin bin/d2plugin-tala
```
would probably work too since we already have `installShellFiles` here
