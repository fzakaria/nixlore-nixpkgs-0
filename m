From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: fix the update script, 0.34.0 -> 0.37.0
Date: Tue, 14 Jul 2026 21:15:23 +0000
Message-ID: <541547.rc3582673484@nixpkgs.nixlore.dev>
In-Reply-To: <541547.rc3581386880@nixpkgs.nixlore.dev>
References: <541547@nixpkgs.nixlore.dev> <541547.rc3581386880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541547#discussion_r3582673484
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -12,29 +12,31 @@
> [...]
>    zstd,
>    versionCheckHook,
> -  nix-update-script,
>  }:
> +let
> +  hashes = {
> +    "x86_64-linux" = "sha256-FG2q69lI8ru45GwxwTm3lTHJp4D5T5FaD8TKwuvPsFs=";
> +    "aarch64-linux" = null;

I think it’s the best solution given that the Docker Sandboxes developers are willing to skip an architecture due to stability issues. There’s no guarantee that the next release will have aarch64-linux support, nor any guarantee this wouldn’t happen again in the future.
