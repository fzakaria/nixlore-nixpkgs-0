From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Sun, 26 Apr 2026 14:24:17 +0000
Message-ID: <512390.rc3143619152@nixpkgs.nixlore.dev>
In-Reply-To: <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3143619152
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

This assumes zig and nix agree on `libExt`.  I am not sure if that holds.  I guess this is safer:

```
install -T ${module}/lib/libghostel-module* $output/ghostel-module${libExt}
```
