From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 09:23:20 +0000
Message-ID: <531744.rc3412373567@nixpkgs.nixlore.dev>
In-Reply-To: <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3412373567
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    "bin/mirth2"
> +    "bin/mirth3"
> +  ];
> +
> +  doCheck = true;
> +
> +  # The raw binary @ $bin will need wrapping to get the stdlib @ $lib, but this
> +  # allows more flexiblity to build one’s own wrapper with a different stdlib.

> allows more flexiblity to build one’s own wrapper with a different stdlib.

suggestion: if this is the goal, then I would suggest to put the `makeWrapper` call in a `postFixup` phase so it can be overridden independently.
