From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_31: init at 2.31.0
Date: Wed, 27 Aug 2025 20:39:00 +0000
Message-ID: <437584.rc2305249775@nixpkgs.nixlore.dev>
In-Reply-To: <437584.rc2305088406@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev> <437584.rc2305088406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584#discussion_r2305249775
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
> @@ -65,6 +65,8 @@ mkMesonExecutable (finalAttrs: {
>                mkdir -p "$HOME"
>              ''
>              + ''
> +              # Needed for nix_api_util_context.nix_store_get_storedir_default
> +              export NIX_STATE_DIR=$(mktemp -d)

It's the same file. We have vendored our nix files from the nix repo here, with some modifications.
