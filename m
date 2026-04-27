From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Mon, 27 Apr 2026 17:12:54 +0000
Message-ID: <512390.rc3149008622@nixpkgs.nixlore.dev>
In-Reply-To: <512390.rc3147855574@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.rc3147855574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3149008622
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

Since it is [impossible][1] to use Nixpkgs `ghostty`, I guess we should also use vendored terminfo to keep them in sync.

[1]: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3148415344
