From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: use `finalAttrs` pattern
Date: Mon, 17 Nov 2025 09:09:31 +0000
Message-ID: <462057.rc2533280811@nixpkgs.nixlore.dev>
In-Reply-To: <462057.patch.314112be7239@nixpkgs.nixlore.dev>
References: <462057@nixpkgs.nixlore.dev> <462057.patch.314112be7239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462057#discussion_r2533280811
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
> @@ -154,10 +158,11 @@ buildGoModule rec {
>          ''
>      }
>      make install.completions install.man
> -    mkdir -p ${HELPER_BINARIES_DIR}
> -    ln -s ${helpersBin}/bin/* ${HELPER_BINARIES_DIR}
> +    mkdir -p ${finalAttrs.env.HELPERS_BINARIES_DIR}
> +    ln -s ${helpersBin}/bin/* ${finalAttrs.env.HELPERS_BINARIES_DIR}

The issue was in here, I fixed it now.
