From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopuz: init at 0.6.0
Date: Mon, 18 May 2026 12:05:26 +0000
Message-ID: <518849.rc3258722393@nixpkgs.nixlore.dev>
In-Reply-To: <518849.patch.aa7cae855436@nixpkgs.nixlore.dev>
References: <518849@nixpkgs.nixlore.dev> <518849.patch.aa7cae855436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518849#discussion_r3258722393
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +      xdotool
> +      wayland
> +      dbus
> +      libopus
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      libopus
> +    ];

If `libopus` is required for both platforms, just do:

```nix
builtInputs = [libopus] ++ (stdenv.isLinux [...]) ++ (stdenv.isDarwin [...]);
```
