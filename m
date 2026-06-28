From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: init at 0.28.6
Date: Sun, 28 Jun 2026 21:36:11 +0000
Message-ID: <498518.rc3488571549@nixpkgs.nixlore.dev>
In-Reply-To: <498518.rc3484163069@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev> <498518.rc3484163069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518#discussion_r3488571549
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

I got hold of an X11 environment to test with, and the removal of any of the remaining three entries similarly cause the GUI to fail to launch in said environment. As it stands, I do really find patching all of them necessary. @SuperSandro2000
