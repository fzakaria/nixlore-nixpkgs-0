From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Mon, 23 Nov 2026 10:12:08 +0000
Message-ID: <583190.rc4664335031@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4643731431@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4643731431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4664335031
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +          cp -rs ${joined}/* $out/
> +          # Remove the symlinked/read-only nix-support brought over by cp -rs
> +          chmod -R +w $out/nix-support || true
> +          rm -rf $out/nix-support
> +          # Create a fresh, fully writable directory for Nix's fixup hook
> +          mkdir -p $out/nix-support
> +        '';
> +      };

For more context, Nix is a bit special.

Contrary to most packaging systems, that install packages in a common install prefix (e.g /usr/lib /usr/include, etc), with packages able to install files in the same folders as other packages (e.g magnum-plugins being able to install into magnum folders). Nix instead, builds each package in isolation, and install them in a hashed path, whose hash corresponds to all inputs used to build the package (called `derivation` in nix).

That is, you end up with paths such as:
- `/nix/store/jgrcpyj99igyn3khpfd0i0pi1iy4kk7k-magnum-2020.06-unstable-2026-11-14`
- `/nix/store/pbldnjzrq2bjxmn0285hys1x5w5d7jjl-magnum-plugins-2020.06-unstable-2026-11-16`
- etc

Changing any input, such as the source commit, a cmake flag, a dependency, etc causes Nix to rebuild the derivation (and anything that depends on it) and install it in a different hash. To make this transparent to users, Nix also patches libraries and executable such that they strictly depend on each other through rpath.

This has many advantages : full reproducibility, ability to have multiple versions of the same software installed at the same time, and so on.

For plugins, this gets a bit tricky: `magnum-plugins` cannot install into `magnum's` install folder. One way to deal with this, for software that cannot be provided multiple plugin paths, is akin to what I did here: build and install derivations into their own install paths, and then create an additional "meta"-package that brings everything together into a single path through symlinks. That is:
- magnum -> installs into `/nix/store/<some-hash>-magnum`
- magnum-plugins -> depends on magnum, installs in `/nix/store/<some-other-hash>-magnum-plugins`
- magnum-with-plugins -> depends on both magnum and magnum-plugins, joins both install folders into a single one through symbolic links: `/nix/store/<some-hash>-magnum-with-plugins` now resembles what you would expect from more traditional packagers, except that everything there is a symbolic link.

This works, but has some drawbacks.

Instead, Nix has full control of the environment in which programs are running, including environment variables. Thus it is more common - whenever possible - to install the plugins into their own separate in-store hash, and simply provide the list of desired plugins path at runtime, e.g through a list in an environment variable. Since Nix has full control over that environment concerns such as ABI compatibility, multiple versions of the same plugins typically disappear. As long as the packaging is done correctly, and the user does not go way out of its way to explicitly shoot himself in the foot.

Now should we do it, I don't know. It does seem to work just fine the current way, and magnum is expected to be used as a library with pretty much with a fixed set of plugins per project, so runtime configuration is not a concern here. Maybe an "if it ain't broke don't fix it" approach makes sense here? And we could always patch it in nixpkgs later on should the need arise?

@nim65s Do you think keeping it as-is would be a huge drawback for acceptance into nixpkgs?
