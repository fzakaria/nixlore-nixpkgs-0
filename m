From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix site-start.el native compilation destination
Date: Mon, 06 Jul 2026 13:57:22 +0000
Message-ID: <538964.rc3529435681@nixpkgs.nixlore.dev>
In-Reply-To: <538964.patch.df361a5b5fdc@nixpkgs.nixlore.dev>
References: <538964@nixpkgs.nixlore.dev> <538964.patch.df361a5b5fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538964#discussion_r3529435681
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -466,9 +466,8 @@ stdenv.mkDerivation (finalAttrs: {
>        | xargs -n $((1000/NIX_BUILD_CORES + 1)) -P $NIX_BUILD_CORES \
>          $out/bin/emacs --batch -l comp --eval "(while argv \
>            (comp-trampoline-compile (intern (pop argv))))"
> -    mkdir -p $out/share/emacs/native-lisp
>      $out/bin/emacs --batch \
> -      --eval "(add-to-list 'native-comp-eln-load-path \"$out/share/emacs/native-lisp\")" \
> +      --eval "(add-to-list 'native-comp-eln-load-path \"$out/lib/emacs/$siteVersionDir/native-lisp\")" \

(This makes me wonder if it is a good idea to put natively compiled files of ELPA packages to `$out/share/emacs/native-lisp`.  But that is beyond the scope of this PR.)
