From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlink: fix build on darwin
Date: Sat, 16 Aug 2025 15:54:10 +0000
Message-ID: <433166.rc2280486221@nixpkgs.nixlore.dev>
In-Reply-To: <433166.patch.2efb4f73f15b@nixpkgs.nixlore.dev>
References: <433166@nixpkgs.nixlore.dev> <433166.patch.2efb4f73f15b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433166#discussion_r2280486221
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlink/package.nix b/pkgs/by-name/wl/wlink/package.nix
> @@ -21,12 +22,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
>  
>    buildInputs = [
>      libusb1
> -    udev
> -  ];
> +  ]
> +  ++ lib.optional stdenv.isLinux udev;

Can you use `lib.optionals` and `stdenv.hostPlatform.isLinux` like above for consistency? I tend to prefer `lib.optionals` over `lib.optional`.

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
```
