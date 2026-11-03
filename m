From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Tue, 03 Nov 2026 21:28:59 +0000
Message-ID: <547296.rc4460654517@nixpkgs.nixlore.dev>
In-Reply-To: <547296.rc4454510622@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.rc4454510622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4460654517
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

I don't follow why `passthru` helps? Surely we can still update the hash if it is a non-passthru drv-attr (the kind that gets made available as a shell variable to the build script)?

Again, this is a super minor semantics discussion, not PR feedback per se.
