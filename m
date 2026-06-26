From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: init at 0.28.6
Date: Fri, 26 Jun 2026 23:30:07 +0000
Message-ID: <498518.rc3484582676@nixpkgs.nixlore.dev>
In-Reply-To: <498518.rc3484163069@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev> <498518.rc3484163069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518#discussion_r3484582676
X-GitHub-Login: hekazu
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

Re-tested on Wayland, while around half of them are in fact fine to take out but the removal of any of the following will cause the GUI to fail to launch:
* `libxkbcommon`
* `vulkan-loader`
* `wayland`

Per my recollection this was the state of things when I started working on the app's inclusion. As testing continued on different systems, the following were added one-by-one both into `buildInputs`and then into the `patchelf` scope so that the GUI would also work on X11:
* `libx11`
* `libxcursor`
* `libxi`

Unfortunately I don't have an X11 environment set up for confirming whether that remains the case. I'll try to contact my X11 using friends to check for me, though I cannot guarantee their availability.
