From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iqtree: 2.3.6 -> 3.0.1
Date: Sat, 03 Jan 2026 21:06:31 +0000
Message-ID: <466377.rc2659150790@nixpkgs.nixlore.dev>
In-Reply-To: <466377.patch.96b7f9953c87@nixpkgs.nixlore.dev>
References: <466377@nixpkgs.nixlore.dev> <466377.patch.96b7f9953c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466377#discussion_r2659150790
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iq/iqtree/package.nix b/pkgs/by-name/iq/iqtree/package.nix
> @@ -32,15 +32,16 @@ stdenv.mkDerivation rec {
> [...]
> +    mainProgram = "iqtree3";
>      license = lib.licenses.lgpl2;
>      maintainers = with lib.maintainers; [ bzizou ];
> -    platforms = [
> -      "x86_64-linux"
> -      "x86_64-darwin"
> -    ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = lib.platforms.linux;
```

Builds fine on aarch64-linux.
