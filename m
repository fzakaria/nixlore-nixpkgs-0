From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: init at 0.28.6
Date: Fri, 26 Jun 2026 21:13:40 +0000
Message-ID: <498518.rc3484163069@nixpkgs.nixlore.dev>
In-Reply-To: <498518.patch.1a8384c1545c@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev> <498518.patch.1a8384c1545c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518#discussion_r3484163069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raphael-xiv/package.nix b/pkgs/by-name/ra/raphael-xiv/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "raphael-xiv"
> +    "--package"
> +    "raphael-cli"
> +  ];
> +
> +  # The GUI application needs most of the buildInputs at runtime, with the exception of libGL
> +  postFixup = ''
> +    patchelf --set-rpath "${lib.makeLibraryPath (lib.lists.remove libGL finalAttrs.buildInputs)}" \

Are all of those truly needed? Usually using buildInputs like that is a big anti pattern.
