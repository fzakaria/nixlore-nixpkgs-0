From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: fix the update script, 0.34.0 -> 0.37.0
Date: Sat, 25 Jul 2026 16:18:57 +0000
Message-ID: <541547.rc3650513943@nixpkgs.nixlore.dev>
In-Reply-To: <541547.rc3581386880@nixpkgs.nixlore.dev>
References: <541547@nixpkgs.nixlore.dev> <541547.rc3581386880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541547#discussion_r3650513943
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

Unfortunately you're too late -- a new version of sbx was just released with arm64-linux support. I'll simplify the PR.
