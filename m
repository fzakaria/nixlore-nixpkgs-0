From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 17:17:51 +0000
Message-ID: <528448.rc3364230201@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3364054517@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3364054517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364230201
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -105,6 +120,14 @@ let
> [...]
>  in
>  {
> +  emacs31 = import ./make-emacs.nix (mkArgs {
> +    pname = "emacs";
> +    version = "31.0.90";
> +    variant = "prerelease";
> +    rev = "emacs-31.0.90";
> +    hash = "sha256-Kptar2/yVZSX41AVYnFiFa3Znbw+Kui7lskwTBEa4Rk=";

The key is to add `--unpack` because `fetchzip` hash the unpacked dir.
