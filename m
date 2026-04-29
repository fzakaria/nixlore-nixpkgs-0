From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: init at 0.28.6
Date: Wed, 29 Apr 2026 09:43:09 +0000
Message-ID: <498518.rc3159986525@nixpkgs.nixlore.dev>
In-Reply-To: <498518.rc2997884724@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev> <498518.rc2997884724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518#discussion_r3159986525
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raphael-xiv/package.nix b/pkgs/by-name/ra/raphael-xiv/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "raphael-xiv"
> +    "--package"
> +    "raphael-cli"
> +  ];
> +
> +  postFixup = ''
> +    patchelf --set-rpath "${lib.makeLibraryPath finalAttrs.runtimeDependencies}" \
> +      "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}"

Right, that does make sense. Since we *are* packaging both `raphael-xiv` and `raphael-cli` here, in the highly unlikely case that the CLI would start to be the favoured way of using the program we still wouldn't want to patch that but do the GUI way instead. Thanks for taking the time to explain the reasoning!

As for moving the handling of the additional dependency removal into the one clause where it is used isn't a bad idea. I've added a clarifying comment and otherwise changed things as suggested.
