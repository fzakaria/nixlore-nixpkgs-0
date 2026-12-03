From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod: enable signature inspection
Date: Thu, 03 Dec 2026 13:37:02 +0000
Message-ID: <592642.rc4785483026@nixpkgs.nixlore.dev>
In-Reply-To: <592642.patch.4152e1cb3601@nixpkgs.nixlore.dev>
References: <592642@nixpkgs.nixlore.dev> <592642.patch.4152e1cb3601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592642#discussion_r4785483026
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
> @@ -58,13 +59,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    mesonFlags = [
>      (lib.mesonOption "sysconfdir" "/etc")
>      (lib.mesonEnable "xz" true)
>      (lib.mesonEnable "zstd" true)
> -    (lib.mesonEnable "openssl" false)
> +    (lib.mesonEnable "openssl" true)

```suggestion
    (lib.mesonEnable "openssl" withOpenssl)
```
