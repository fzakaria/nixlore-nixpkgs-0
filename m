From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 18:43:32 +0000
Message-ID: <528448.rc3364685534@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3363618386@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3363618386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364685534
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -105,6 +105,36 @@ let
>      };
>  in
>  {
> +  emacs31 = import ./make-emacs.nix (mkArgs {
> +    pname = "emacs";
> +    version = "31.0.90";

What do you mean by "fallback to downloading the whole repo"?

```nix
  emacs31 = import ./make-emacs.nix (mkArgs {
    pname = "emacs";
    version = "31.0.90";
    variant = "mainline";
    rev = "emacs-31.0.90";
    hash = "sha256-Rzlnn+NKQ+jICXLNop27RnVInq79myn4hueJieDO2Ck=";
  });
```

seems to work well: it takes less than 2 minutes to download the src

```
nix build -f . emacs31-pgtk.src -L
this derivation will be built:
  /nix/store/l7c8bhhq2m1v0r2559fdxpfx78vp37a6-emacs.drv
building '/nix/store/l7c8bhhq2m1v0r2559fdxpfx78vp37a6-emacs.drv'...
emacs> structuredAttrs is enabled
emacs> exporting https://https.git.savannah.gnu.org/git/emacs.git (rev emacs-31.0.90) into /nix/store/4b07ky9wgzags3p35dxzhnjxa7h9p788-emacs
emacs> Initialized empty Git repository in /nix/store/4b07ky9wgzags3p35dxzhnjxa7h9p788-emacs/.git/
emacs> remote: Enumerating objects: 5894, done.
emacs> remote: Counting objects: 100% (5894/5894), done.
emacs> remote: Compressing objects: 100% (5375/5375), done.
emacs> remote: Total 5894 (delta 826), reused 2144 (delta 302), pack-reused 0 (from 0)
emacs> Receiving objects: 100% (5894/5894), 52.99 MiB | 3.46 MiB/s, done.
emacs> Resolving deltas: 100% (826/826), done.
emacs> From https://https.git.savannah.gnu.org/git/emacs
emacs>  * tag               emacs-31.0.90 -> FETCH_HEAD
emacs> Switched to a new branch 'fetchgit'
emacs> refer to FETCH_HEAD as its original name refs/tags/emacs-31.0.90
emacs> removing `.git'...
```

---

As a distribution, we should try to avoid indirections if possible.
