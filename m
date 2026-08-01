From: "lanice" <lanice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookorbit: init at 2.8.1, nixos/bookorbit: init module
Date: Sat, 01 Aug 2026 03:02:59 +0000
Message-ID: <531375.rc3694451101@nixpkgs.nixlore.dev>
In-Reply-To: <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
References: <531375@nixpkgs.nixlore.dev> <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531375#discussion_r3694451101
X-GitHub-Login: lanice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib
> +    cp -r deploy/* $out/lib/
> +    cp -r client/dist $out/lib/public
> +    cp -r server/src/db/migrations $out/lib/migrations

```suggestion
    cp -r server/src/db/migrations $out/lib/migrations
    cp -r koreader-plugin $out/lib/koreader-plugin
```

I'd include the koreader plugin, otherwise the "Download Plugin" button in BookOrbit -> Settings -> KOReader just fails with a 500.
