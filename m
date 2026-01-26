From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimage: init at 0.12.3
Date: Mon, 26 Jan 2026 23:21:54 +0000
Message-ID: <483922.rc2729647370@nixpkgs.nixlore.dev>
In-Reply-To: <483922.patch.fb18cba307cf@nixpkgs.nixlore.dev>
References: <483922@nixpkgs.nixlore.dev> <483922.patch.fb18cba307cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483922#discussion_r2729647370
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimage/package.nix b/pkgs/by-name/ri/rimage/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    [
> +      cmake
> +      nasm
> +      perl
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      qemu
> +    ];

```suggestion
  nativeBuildInputs = [
    cmake
    nasm
    perl
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    qemu
  ];
```

I don't think think `pkgs` is supposed to be used in that way.
