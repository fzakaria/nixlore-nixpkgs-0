From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plus-jakarta-sans: init at 2.7.1
Date: Sun, 10 Aug 2025 10:31:01 +0000
Message-ID: <432478.rc2265220682@nixpkgs.nixlore.dev>
In-Reply-To: <432478.patch.4cf97d64a179@nixpkgs.nixlore.dev>
References: <432478@nixpkgs.nixlore.dev> <432478.patch.4cf97d64a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432478#discussion_r2265220682
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plus-jakarta-sans/package.nix b/pkgs/by-name/pl/plus-jakarta-sans/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-+ghkQ4/wxou3FB68ceCwBeGrSCaHJhb16MybvN6mCSc=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/fonts/truetype
> +    cp PlusJakartaSans-$version/*/PlusJakartaSans*.ttf $out/share/fonts/truetype

it's more common to use GNU install in Nixpkgs
```suggestion
    install -Dm644 PlusJakartaSans-$version/*/PlusJakartaSans*.ttf -t $out/share/fonts/truetype
```
