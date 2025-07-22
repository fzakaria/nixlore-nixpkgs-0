From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Tue, 22 Jul 2025 12:57:28 +0000
Message-ID: <426525.rc2222452439@nixpkgs.nixlore.dev>
In-Reply-To: <426525.patch.9d4bbcda3a04@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.patch.9d4bbcda3a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2222452439
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira/package.nix b/pkgs/by-name/ph/phira/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      clang # for crate coreaudio-sys
> +    ];
> +
> +  patches = [
> +    ./ffmpeg.patch # use dynamically linked ffmpeg instead of expecting static lib
> +    ./stable-features.patch

Use more verbose filename, for example


```suggestion
    ./dont_use_experimental_features.patch
```
