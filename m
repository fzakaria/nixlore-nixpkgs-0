From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: init at 0.28.6
Date: Fri, 26 Jun 2026 22:29:33 +0000
Message-ID: <498518.rc3484419024@nixpkgs.nixlore.dev>
In-Reply-To: <498518.rc3484163069@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev> <498518.rc3484163069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518#discussion_r3484419024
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

A far as my testing has shown, if I remove any of the other `buildInputs` from the patchelf invocation the GUI will fail to open one way or another. I will run my testing again to make sure nothing has changed in the meantime, but I don't expect it to have done so.
