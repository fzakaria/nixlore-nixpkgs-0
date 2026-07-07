From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix site-start.el native compilation destination
Date: Tue, 07 Jul 2026 06:24:59 +0000
Message-ID: <538964.rc3534128146@nixpkgs.nixlore.dev>
In-Reply-To: <538964.rc3529435681@nixpkgs.nixlore.dev>
References: <538964@nixpkgs.nixlore.dev> <538964.rc3529435681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538964#discussion_r3534128146
X-GitHub-Login: panchoh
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

You mean that we should perhaps dump them into `$out/lib/emacs/$siteVersionDir/native-lisp` so they get used right away?
