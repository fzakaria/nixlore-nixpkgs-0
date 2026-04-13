From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: 2.0.0-rc4 -> 2.0.1
Date: Mon, 13 Apr 2026 13:42:43 +0000
Message-ID: <503011.rc3073382830@nixpkgs.nixlore.dev>
In-Reply-To: <503011.rc2982430347@nixpkgs.nixlore.dev>
References: <503011@nixpkgs.nixlore.dev> <503011.rc2982430347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503011#discussion_r3073382830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zr/zrok/package.nix b/pkgs/by-name/zr/zrok/package.nix
> @@ -20,39 +24,48 @@ let
> [...]
> -
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/bin
> -    cp zrok $out/bin/
> -    chmod +x $out/bin/zrok
> +    install -D --mode=0755 zrok2 $out/bin/zrok

nix changes the mod to that in the nix store later but if autopatch elf still needs the writeable, whatever
