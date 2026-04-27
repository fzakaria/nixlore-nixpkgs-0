From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Mon, 27 Apr 2026 00:03:46 +0000
Message-ID: <512390.rc3144387252@nixpkgs.nixlore.dev>
In-Reply-To: <512390.rc3143619152@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.rc3143619152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3144387252
X-GitHub-Login: Vonfry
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

zig build defines the lib is dynamic in `build.zig`, and zig will generate the filename according to system. I think naming here is safer.
