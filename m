From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrizer: Allow multiarch builds to work
Date: Mon, 22 Dec 2025 13:24:05 +0000
Message-ID: <473274.rc2639874552@nixpkgs.nixlore.dev>
In-Reply-To: <473274.patch.261e6a65d9b1@nixpkgs.nixlore.dev>
References: <473274@nixpkgs.nixlore.dev> <473274.patch.261e6a65d9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473274#discussion_r2639874552
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
> @@ -72,10 +80,6 @@ rustPlatform.buildRustPackage rec {
> [...]
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ Scrumplex ];
> -    platforms = [
> -      "x86_64-linux"
> -      "i686-linux"
> -      "aarch64-linux"
> -    ];
> +    platforms = lib.platforms.linux;

`lib.platform.linux` evaluates to: 
```
[
  "aarch64-linux"
  "armv5tel-linux"
  "armv6l-linux"
  "armv7a-linux"
  "armv7l-linux"
  "i686-linux"
  "loongarch64-linux"
  "m68k-linux"
  "microblaze-linux"
  "microblazeel-linux"
  "mips-linux"
  "mips64-linux"
  "mips64el-linux"
  "mipsel-linux"
  "powerpc-linux"
  "powerpc64-linux"
  "powerpc64le-linux"
  "riscv32-linux"
  "riscv64-linux"
  "s390-linux"
  "s390x-linux"
  "x86_64-linux"
]
```

We definitely don't support all of these.
