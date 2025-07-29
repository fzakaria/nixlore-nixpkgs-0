From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Tue, 29 Jul 2025 06:30:57 +0000
Message-ID: <426156.rc2238671661@nixpkgs.nixlore.dev>
In-Reply-To: <426156@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2238671661
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +          $NATDIR/
> +
> +    mkdir -p $out/bin/
> +    for item in ${depsBin}/bin/*; do
> +        ln -s $(readlink -mn $item) \
> +              $out/bin/$(basename $item)
> +    done
> +  '';

This implementation mixes building `emacs-eaf/emacs-application-framework` and the wrapping logic into one derivation.  One issue it brings is that users need to re-compile `emacs-eaf/emacs-application-framework` each time they changes `enabledApps`.  

If we separate building `emacs-eaf/emacs-application-framework` and the wrapping logic into 2 derivations, we can reuse the built result of `emacs-eaf/emacs-application-framework` when changing `enabledApps`.  To do so, we may need to change the way we supply the python interpreter from patching (`substituteInPlace`) to putting it in `/bin/`.

---

This is an improvement suggestion.  Feel free to ignore it or implement it in a future PR.
