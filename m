From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Wed, 04 Nov 2026 01:07:25 +0000
Message-ID: <547296.rc4462384247@nixpkgs.nixlore.dev>
In-Reply-To: <547296.rc4454510622@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.rc4454510622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4462384247
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  postPatch = ''
> +    patchShebangs src/version.py
> +
> +    substituteInPlace amethyst-mod-manager amethyst-mod-manager-cli \
> +        --replace-fail "exec python3" "exec ${python3Packages.python.interpreter}"
> +
> +    # amethyst_filegraph
> +    install ${finalAttrs.passthru.amethyst-filegraph}/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so

> Note that you must add the subpackage to passthrough in order for nix-update to be able to access it.

(From nix-update docs). I have a feeling this is just poorly worded, and what it means to say is that the subpackage must be available as an attribute of the main derivation. That could be a passthru attr, or a normal drv attr. But maybe I'm wrong.

Looking at the diff you shared, I suppose we can avoid needing a separate filegraph derivation at all.

Edit: I think it's maybe cleaner as a separate derivation though, given the cargo stuff all relates to the filegraph build.
