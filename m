From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Mon, 27 Apr 2026 13:56:54 +0000
Message-ID: <512390.rc3147814596@nixpkgs.nixlore.dev>
In-Reply-To: <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3147814596
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      cp -rLT ${finalAttrs.deps} "$ZIG_GLOBAL_CACHE_DIR/p"
> +      chmod -R u+w "$ZIG_GLOBAL_CACHE_DIR/p"
> +    '';
> +  });
> +
> +  libExt = stdenv.hostPlatform.extensions.sharedLibrary;
> +in
> +melpaBuild {

Upstream has a non-default [recipe].  I do not think we should use that recipe as is here.  For example, we do not need zig-related parts such as `src` and `build.zig`.  But some of that recipe is indeed useful, such as, `etc`.

What about adding this line:
```
files = ''(:defaults "etc")'';
```

[recipe]: https://github.com/melpa/melpa/blob/master/recipes/ghostel
