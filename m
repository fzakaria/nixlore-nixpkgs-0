From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homarr: init at 1.31.0
Date: Mon, 04 Aug 2025 23:24:19 +0000
Message-ID: <430235.rc2252783030@nixpkgs.nixlore.dev>
In-Reply-To: <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
References: <430235@nixpkgs.nixlore.dev> <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430235#discussion_r2252783030
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homarr/package.nix b/pkgs/by-name/ho/homarr/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    makeWrapper ${lib.getExe pnpm} $out/bin/homarr-migrate \
> +      --set PATH ${
> +        lib.makeBinPath [
> +          pnpm
> +          nodejs
> +          dotenv-cli
> +          coreutils
> +          bash

these seem to be necessary for pnpm scripts (which I guess launch `sh` among other things)
