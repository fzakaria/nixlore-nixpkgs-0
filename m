From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Wed, 21 Oct 2026 14:48:29 +0000
Message-ID: <575985.rc4338268478@nixpkgs.nixlore.dev>
In-Reply-To: <575985.patch.00045e9c8eb9@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.patch.00045e9c8eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4338268478
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +        --replace-fail 'libmpv.so' '${lib.getLib mpv-unwrapped}/lib/libmpv.so'
> +    popd || true
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -r ./ -T $out/

```suggestion
    cp -r ./ -T "$out"/
```
