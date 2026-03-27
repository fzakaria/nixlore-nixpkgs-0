From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: init at 0.28.6
Date: Fri, 27 Mar 2026 10:22:05 +0000
Message-ID: <498518.rc3000162651@nixpkgs.nixlore.dev>
In-Reply-To: <498518.rc2997883239@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev> <498518.rc2997883239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518#discussion_r3000162651
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raphael-xiv/package.nix b/pkgs/by-name/ra/raphael-xiv/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    libx11
> +    libxcursor
> +    libxi
> +    vulkan-loader
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    wayland
> +  ];

The `runtimeDependencies` are very close to being the same as `buildDependencies`, so I do suppose I could also represent them with `remove libGL buildDependecies`, or if we are not being too fussy about it by giving the whole of `buildDependencies` to `patchelf` since *for now* it is just one extra package. Now that you mention it I do agree that representing the difference as duplicating most of the list isn't the way to go, so which of the approaches to fix it would you think is better for this?
