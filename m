From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 20:04:04 +0000
Message-ID: <563175.rc4097938249@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4097938249
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -246,6 +260,9 @@ runCommand (lib.appendToName "with-packages" emacs).name
>          --subst-var-by bash ${emacs.stdenv.shell} \
>          --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
>          --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
> +        --subst-var-by wrapperSiteData "$deps/share" \
> +        --subst-var-by withFontconfig "${lib.boolToString withFontconfig}" \
> +        --subst-var-by wrapperFontconfigFile "${fontconfigFile}" \

If darwin Emacs does not use fontconfig, then maybe these lines can be omitted?
