From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 15:32:03 +0000
Message-ID: <528448.rc3363680229@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3363618386@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3363618386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3363680229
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

Some context:

- We used to fetch from git using `fetchFromSavannah`.  `fetchFromSavannah` is not necessary, we can use `fetchgit` instead.
- `fetchFromSavannah` was not reliable.  In #436020 (and #437637), `fetchFromSavannah` was replaced with mirrors.  Mirrors are not necessary, we can replace `fetchFromSavannah` with `fetchgit`.
