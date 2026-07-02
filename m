From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 02 Jul 2026 23:38:42 +0000
Message-ID: <527821.rc3516629079@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435404635@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435404635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516629079
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
> @@ -1,32 +1,46 @@
> [...]
> +
> +  buildInputs = [
> +    nftables
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    llvmPackages.libclang

`strictDeps` didn't work for me, but I found `rustPlatform.bindgenHook` and scrapped all of the manual work for it
