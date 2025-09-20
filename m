From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 13:22:07 +0000
Message-ID: <444603.rc2365628600@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.df7054275532@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.df7054275532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2365628600
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname,
> +  sourceRoot ? pname,
> +  extraCmakeFlags ? [ ],
> +  extraNativeBuildInputs ? [ ],
> +  removeFindModules ? [ ],
> +  ...
> +}@args:
> +stdenv.mkDerivation (

The new pattern for `stdenv.mkDerivation` but with new defaults is `lib.extendMkDerivation`.

See [pkgs/build-support/build-typst-package.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-typst-package.nix#L27) for an example that's really close to this one.
