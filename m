From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 12 Jan 2026 21:01:30 +0000
Message-ID: <479368.rc2683896823@nixpkgs.nixlore.dev>
In-Reply-To: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2683896823
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    runHook preInstall
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p "$out/lib/hytale-launcher" "$out/bin"
> +
> +    install -Dm755 "hytale-launcher" "$out/lib/hytale-launcher/hytale-launcher"
> +
> +    makeWrapper "$out/lib/hytale-launcher/hytale-launcher" "$out/bin/hytale-launcher" \

It's not necessary to move it into lib when creating a wrapper for it, `wrapProgram` does this automatically by moving the the original file into `$out/bin/.hytale-launcher-wrapped` (confusingly, as this is the unwrapped variant) and the final wrapped binary will be in `$out/bin/hytale-launcher`.
```suggestion
    mkdir -p "$out/bin"

    install -Dm755 "hytale-launcher" "$out/bin/hytale-launcher"

    wrapProgram "$out/bin/hytale-launcher" \
```

I'm not sure what's the convention on darwin, but probably you can use it there too.
