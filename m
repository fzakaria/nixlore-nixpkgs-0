From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.95.05 -> 580.105.08 (x86_64 only)
Date: Sun, 09 Nov 2025 22:37:00 +0000
Message-ID: <458794.rc2508368343@nixpkgs.nixlore.dev>
In-Reply-To: <458794.patch.a5daf6745dcc@nixpkgs.nixlore.dev>
References: <458794@nixpkgs.nixlore.dev> <458794.patch.a5daf6745dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458794#discussion_r2508368343
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -72,12 +72,32 @@ rec {
> [...]
> +    sha256_aarch64 =
> +      if stdenv.hostPlatform.system == "aarch64-linux" then
> +        "sha256-zLRCbpiik2fGDa+d80wqV3ZV1U1b4lRjzNQJsLLlICk="
> +      else
> +        null;
> +    openSha256 =
> +      if stdenv.hostPlatform.system == "aarch64-linux" then
> +        "sha256-IogHg6sa8/VTWQdtN7nxL4TMFD5NxE8i9QyOd1JpV6A="

This hash doesn't match the one in the previous release
```suggestion
        "sha256-RFwDGQOi9jVngVONCOB5m/IYKZIeGEle7h0+0yGnBEI="
```
