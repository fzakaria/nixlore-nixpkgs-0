From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.61.0 -> 3.0.0
Date: Sat, 31 Oct 2026 18:13:01 +0000
Message-ID: <577836.rc4432747427@nixpkgs.nixlore.dev>
In-Reply-To: <577836.patch.6e50f92999b3@nixpkgs.nixlore.dev>
References: <577836@nixpkgs.nixlore.dev> <577836.patch.6e50f92999b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577836#discussion_r4432747427
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i2/i2pd/package.nix b/pkgs/by-name/i2/i2pd/package.nix
> @@ -35,16 +32,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  enableParallelBuilding = true;
> +  preConfigure = ''
> +    cd build
> +  '';
>  
> -  installPhase = ''
> -    install -D i2pd $out/bin/i2pd
> +  preInstallPhase = ''

`preInstallPhase` isn’t recognized by stdenv, please replace it with:
```
  postInstall = ''
    install -Dm444 ../contrib/i2pd.service \
      "$out/etc/systemd/system/i2pd.service"
    installManPage ../debian/i2pd.1
   '';
```
