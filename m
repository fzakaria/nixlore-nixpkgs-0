From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.jabber: build with OMEMO support
Date: Sun, 14 Jun 2026 19:26:12 +0000
Message-ID: <531487.rc3410100105@nixpkgs.nixlore.dev>
In-Reply-To: <531487.patch.8f6347076c7c@nixpkgs.nixlore.dev>
References: <531487@nixpkgs.nixlore.dev> <531487.patch.8f6347076c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531487#discussion_r3410100105
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
> @@ -20,5 +20,21 @@ in
> [...]
> +    nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.pkg-config ];
> +
> +    # We need to run this in postInstall for package directory to become available
> +    postInstall =
> +      (old.postInstall or "")
> +      + "\n"
> +      + ''
> +        pushd $out/share/emacs/site-lisp/elpa/jabber-**/src

```suggestion
        pushd $out/share/emacs/site-lisp/elpa/jabber-*/src
```

Maybe it's better to avoid using two `*` to reduce confusion since `globstar` is not enabled.
