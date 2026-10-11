From: "ConcurAc" <ConcurAc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Sun, 11 Oct 2026 12:35:52 +0000
Message-ID: <516038.rc4241585666@nixpkgs.nixlore.dev>
In-Reply-To: <516038.rc4195805306@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.rc4195805306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4241585666
X-GitHub-Login: ConcurAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom/package.nix b/pkgs/by-name/re/retrom/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    # See https://github.com/nrwl/nx/issues/22445
> +    faketty pnpm nx build:desktop retrom-client-web
> +  '';
> +
> +  passthru.updateScript = {
> +    command = [ ./update.sh ];
> +    supportedFeatures = [ "commit" ];
> +  };

Good to know that the update script supports pnpmDeps, I observed it working without using `--custom-dep` so just added the script as is.
