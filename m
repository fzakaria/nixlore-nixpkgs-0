From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cline: init at 3.0.65
Date: Fri, 02 Oct 2026 03:18:27 +0000
Message-ID: <568905.rc4162577543@nixpkgs.nixlore.dev>
In-Reply-To: <568905.patch.d6b380c5cf7a@nixpkgs.nixlore.dev>
References: <568905@nixpkgs.nixlore.dev> <568905.patch.d6b380c5cf7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568905#discussion_r4162577543
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
> @@ -0,0 +1,286 @@
> [...]
> +    find . -type d -name node_modules -prune -exec chmod -R u+w {} +
> +
> +    # The build shells out to node_modules/.bin shims, which carry
> +    # `#!/usr/bin/env node` shebangs. The sandbox has no /usr, so the kernel
> +    # cannot exec them until they name a store interpreter. patchShebangs
> +    # skips symlinks, so it has to be pointed at the whole tree rather than
> +    # at the .bin directories themselves.
> +    patchShebangs node_modules apps sdk

I would do that during the `configurePhase`.
