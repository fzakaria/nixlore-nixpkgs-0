From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmap: fix static build
Date: Tue, 09 Jun 2026 16:25:04 +0000
Message-ID: <526970.rc3382234598@nixpkgs.nixlore.dev>
In-Reply-To: <526970.patch.8b41c4f05570@nixpkgs.nixlore.dev>
References: <526970@nixpkgs.nixlore.dev> <526970.patch.8b41c4f05570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526970#discussion_r3382234598
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
> @@ -53,11 +54,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      pcre2
> -    liblinear
>      libssh2
>      libpcap
>      openssl
>      zlib
> +  ]
> +  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform liblinear) [

```suggestion
  ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
```
