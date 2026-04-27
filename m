From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Mon, 27 Apr 2026 10:08:53 +0000
Message-ID: <512390.rc3146461245@nixpkgs.nixlore.dev>
In-Reply-To: <512390.rc3143619152@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.rc3143619152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3146461245
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  libExt = stdenv.hostPlatform.extensions.sharedLibrary;
> +in
> +melpaBuild {
> +  inherit src pname version;
> +
> +  postInstall = ''
> +    output=$(echo $out/share/emacs/site-lisp/elpa/ghostel-*)
> +    install -T ${module}/lib/libghostel-module${libExt} $output/ghostel-module${libExt}

It turns out that their logic are actually not the same:

- [nix]
- [zig]

The difference is about windows so I am fine with either of these two ways.

[nix]: https://github.com/NixOS/nixpkgs/blob/25fa181e66ea4becdebde241717ddc8088760909/lib/systems/default.nix#L181-L189
[zig]: https://github.com/dakra/ghostel/blob/387c275475031c3c3b41ff4d2c202fbeaef470a7/build.zig#L126-L131
