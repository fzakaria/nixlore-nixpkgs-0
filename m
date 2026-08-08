From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 08 Aug 2026 08:08:02 +0000
Message-ID: <510274.rc3740309024@nixpkgs.nixlore.dev>
In-Reply-To: <510274.rc3142149187@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.rc3142149187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3740309024
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,144 +1,146 @@
> [...]
> +      inherit (finalAttrs)
> +        pname
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      fetcherVersion = 3;
> +      hash = "sha256-l7vQnLsroPCbbYWOdj+w9+1FegVCjdojGM8C5gOO9c8=";

`nix-update` evaluates `pnpmDeps.outputHash`, and `pnpmDeps` lives on `stash.frontend` rather than on `stash`, so `nix-update stash` never sees this hash at all. `--subpackage frontend` makes it descend into `stash.frontend`
